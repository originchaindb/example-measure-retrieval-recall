# Measure retrieval recall

**Historical archives** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#4001) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#measure-retrieval-recall)

**Did the search recover all the useful records?** A historian needs every relevant note about a journey. Even a lovely answer can miss an important part of the story if a source never reaches the model.

Imagine three marked letters hidden among ordinary mail. Recall asks how many marked letters the search brought back.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-measure-retrieval-recall.git
cd example-measure-retrieval-recall
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | relevant | found |
| --- | --- | --- |
| A | 1 | 1 |
| B | 1 | 0 |
| C | 0 | 1 |
| D | 1 | 1 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.documents` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id
FROM unishop.documents
WHERE relevant = 1
AND found = 0;
```

Find relevant records with a zero in the found column. Letter B is missing. Look at its words when you improve the search.

### 2. Answer the question

```sql
SELECT SUM(relevant) AS needed, SUM(relevant * found) AS recovered
FROM unishop.documents;
```

Count the marked records and the ones recovered. Two of three arrived. That's our recall for this one question.

```json
[
  {
    "needed": 3,
    "recovered": 2
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Try finding B as well. Adding an unrelated letter would increase the workload without improving recall.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
