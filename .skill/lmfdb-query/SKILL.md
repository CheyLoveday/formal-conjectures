---
name: lmfdb-query
metadata:
  display_name: "LMFDB: Query & Analysis"
  category: "Databases"
  logo: "logos/lmfdb.png"
  long_description: |-
    Explore the L-functions and Modular Forms Database through its official
    read-only MCP endpoint. Discover tables and mathematical documentation,
    inspect schemas, and use targeted SQL queries, joins, counts, and statistics
    to investigate mathematical objects. Export larger query results into the
    project for analysis.

    Report query scope and sources. The database mirror may lag production, and
    examples are not universal proofs.

    [GitHub source](https://github.com/AndrewVSutherland/lmfdb-mcp)
description: "Query LMFDB objects, compute statistics, and export data for analysis."
---

# Query LMFDB

Use the official endpoint `https://mcp.lmfdb.org/mcp` (no authentication).
The [upstream server](https://github.com/AndrewVSutherland/lmfdb-mcp)
provides read-only access to a PostgreSQL mirror. Data may lag production;
database examples are evidence, not proofs of universal mathematical claims.

## Connect in Open Math OS

Use existing LMFDB tools if available. Otherwise call `mcp_connect`:

```json
{"name":"lmfdb","url":"https://mcp.lmfdb.org/mcp","tools":["overview","list_tables","describe_table","search_knowls","sample_rows","run_sql","count_rows","table_stats","export_query"]}
```

Use the returned tools and environment selector. Start with `overview`.
The connection lasts for the current agent; connect again in a new agent.
This requires `mcp_connect` to be available to this agent; no Python server or
database credentials are needed. If absent, report the missing tool: the runtime
or the agent's access may need updating. Do not construct a plugin by hand.

## Query

1. Use `overview` to find the relevant section and hub table. Use
   `search_knowls` when column meanings are unclear.
2. Read `describe_table` before writing SQL. Inspect a small `sample_rows`
   result when types or labels are ambiguous.
3. Select needed columns, with targeted filters and a small `LIMIT`.
   Prefer one aggregate or join to many individual queries. Confirm join
   keys and cardinality so counts are not multiplied.
4. For bulk analysis, use `export_query` and download its short-lived URL
   into the project. Keep bulk rows out of the conversation. Do not upload
   private project data as part of a public database query.
5. Report the SQL, relevant table and labels, units and filtering limits.
   Cite corresponding LMFDB object pages when useful.

The adapter bounds a response to 1 MiB: reduce the query or use export if
exceeded. On timeout or connection failure, report it and inspect plugin
status; interrupted calls are not automatically replayed.

Other MCP clients can configure the same endpoint using their native
Streamable HTTP support. The startup recipe above is specific to Open Math OS.
