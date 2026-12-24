from contextlib import asynccontextmanager

import asyncpg
from fastapi import FastAPI, Query


@asynccontextmanager
async def lifespan(app: FastAPI):
    app.state.pool = await asyncpg.create_pool(
        host="postgres",
        port=5432,
        database="sonamute",
        user="api",
        password="YOUR_PASSWORD",
        min_size=2,
        max_size=10,
    )
    yield
    await app.state.pool.close()


app = FastAPI(lifespan=lifespan)


@app.get("/monthly")
async def monthly(
    term: str,
    attr: str = "All",
    limit: int = Query(10000, ge=1, le=50000),
):
    async with app.state.pool.acquire() as conn:
        rows = await conn.fetch(
            """
            SELECT *
            FROM monthly
            WHERE term = $1
              AND attr = $2
            ORDER BY day
            LIMIT $3
            """,
            term,
            attr,
            limit,
        )

    return [dict(row) for row in rows]


@app.get("/yearly")
async def yearly(
    term: str,
    attr: str = "All",
    limit: int = Query(10000, ge=1, le=50000),
):
    async with app.state.pool.acquire() as conn:
        rows = await conn.fetch(
            """
            SELECT *
            FROM yearly
            WHERE term = $1
              AND attr = $2
            ORDER BY day
            LIMIT $3
            """,
            term,
            attr,
            limit,
        )

    return [dict(row) for row in rows]
