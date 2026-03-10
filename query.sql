-- name: GetById :one
SELECT
    id, original_url, short_url, expired_at, created_at
FROM
    urldb
WHERE
    id = $1
    AND deleted = false;

-- name: GetByShortUrl :one
SELECT
    id, original_url, short_url, expired_at, created_at
FROM
    urldb
WHERE
    short_url = $1
    AND deleted = false;

-- name: AddUrl :one
INSERT INTO
    urldb (original_url, short_url, expired_at)
VALUES
    ($1, $2, $3)
RETURNING
    id;

-- name: DeleteUrl :exec
UPDATE 
    urldb
SET 
    deleted = TRUE
WHERE 
    id = $1;
