# STL
from datetime import UTC, datetime

# LOCAL
from sonamute.utils import int_to_uuid
from sonamute.smtypes import KnownPlatforms

IGNORED_COMMUNITIES_MAP: dict[int, set[int]] = {
    KnownPlatforms.Discord.value: {
        -1,
        # 788131082151002123,  # toki ma
        # 845822437434196048,  # kokanu
        # 860975810331934770,  # kiku tuki tiki
        # 1123811617453375578,  # tokiponidos
    },
}


# NOTE: these are langsimp channels specific to toki pona
# 1067915813153165453 - resources
# 1067915699386855545 - tp general
# 1067918978699251732 - random thread
# 1388900276869533809 - random thread
IGNORED_CONTAINERS_MAP: dict[int, set[int]] = {
    KnownPlatforms.Discord.value: {
        316066233755631616,  # mapona/jaki
        759969963992940585,  # ma pona/jaki lawa
        786041291707777034,  # mapona/ako
        842196795756249118,  # ma pona/invite lawa
        895303838662295572,  # maponasewi/tokinanpa; this is a pluralkit user.
        914305039764426772,  # ma pali/wikipesija
        1031260120904114316,  # ma ante/animal farm spam thing
        1128714905932021821,  # mamusi/ako
        1187212477155528804,  # mapona/toki-suli/musitokipiantesitelenwan
        1279459569160163440,  # mapona/toki-suli/musi Ako nanpa tu
        1366284542834376755,  # mapona/toki-suli/o ike e sona ilo
        1510089529246224455,  # mapona/toki-suli/toki Gibberish
        1509549970368364638,  # mapona/toki-suli/Empire of Xednov
        949775981026115607,  # langsimp/general (false positive rate too high)
        992820413618999328,  # langsimp/serbo-croatian
        953079738124087306,  # langsimp/tagalog
        951900993463914507,  # langsimp/dutch
        977774628044947506,  # langsimp/polish
        950076995973316638,  # langsimp/south american langs
        950076751290191903,  # langsimp/spanish
        1124442099564171394,  # langsimp/turkish challenge
    }
}

IGNORED_AUTHORS_MAP: dict[int, set[int]] = {
    KnownPlatforms.Discord.value: {
        937872123085602896,  # old wikipesija logger
        1074390249981096047,  # wikipesija logger
        1135620786183491725,  # old ma musi minecraft logger
        1135634171734261830,  # ma musi minecraft logger
        1213156131006845020,  # sona.pona.la logger
        950311805845139506,  # "o sitelen lon lipu sina"
        790443487912656916,  # ilo ako
    },
    KnownPlatforms.Telegram.value: {
        307460571,  # old welcome bot in telegram
    },
    KnownPlatforms.Reddit.value: {
        11063919,  # u/AutoModerator
        2217047718867,  # u/tokipona-ModTeam
    },
}
# platform to container, then container to message ID range
IGNORED_MESSAGES_MAP: dict[
    int,
    dict[
        int,
        list[tuple[int, int]],
    ]
    | dict[str, list[str]],
] = {
    KnownPlatforms.Discord.value: {
        # tomo-toki-pini-ante, kapilu and ghoom playing chess
        545467374254555137: [(769214584611012628, 769236383021531217)],
        # tomo-toki-ante, lon insa pi tomo mi spam
        599425964325470209: [
            # oct10 to oct16, 2020
            (896905274126917652, 898958125506371665),
            # nov28 to dec04, 2020
            (913861525729574912, 916918547152769104),
        ],
        # 851665652452556840 : [
        #     (1, 1),
        # ]
    },
    KnownPlatforms.Publication.value: {
        "2023-08-15/Nasi": [
            "#len",
            'span[style*="overflow-wrap: anywhere"][style*="text-align: center"]',
        ],  # nasi has two massive individual lines that are part of its ARG
    },
}


EPOCH_INIT = datetime(2001, 8, 8, tzinfo=UTC)
NDAYS = 7 * 4

MAX_TERM_LEN = 6
MIN_HITS_NEEDED = 40
MIN_SENTS_NEEDED = 20
LONG_SENTENCE_LEN = 4
