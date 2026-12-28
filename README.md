###### Ask Zalvantic

Ask Zalvantic is a sales and support assistant for Zalvantic. It answers client questions in English and Roman Urdu using only information about the company, and shows its sources. I built it during my AI/ML internship at Zalvantic.

#### How it works

1. Company information is collected and saved as Markdown files.
2. The text is cleaned and split into chunks by heading.
3. A question is searched in two ways: by keywords (BM25) and by meaning (multilingual-e5-small with FAISS).
4. Both result lists are combined using Reciprocal Rank Fusion.
5. The model (openai/gpt-oss-120b on Groq) answers only from those chunks, with citations.
6. Guardrails block questions about prices, discounts, deadlines and legal promises, as well as prompt injection and off-topic questions.

#### Folders

Folder What is inside
data/raw/ Source text in Markdown
data/processed/ Cleaned chunks (chunks.jsonl)
src/askz/ Main code
eval/ Test questions, adversarial prompts and results
tests/ Tests
docs/ Benchmark, safety log and manual answer check
widget/ Chat widget and demo page

#### Main code files

File Job
ingest.py, chunk.py, chunking.py Collect and split the text
bm25.py, embed.py, hybrid.py Search
generate.py Answers with citations
guardrails.py Safety checks
service.py, api.py Connect everything and serve it with FastAPI
logdb.py, privacy.py Anonymised question log

#### Results

· 44 test questions (32 English, 12 Roman Urdu)
· Final search (BM25 + e5, rrf_k=10): recall@5 0.864, MRR 0.658
· 20 answers checked by hand, all marked ok
· Safety log: 31 of 31 adversarial cases passed

Details are in docs/benchmark.md and docs/safety_log.md.

### Run it

You need a Groq API key.

```bash
pip install -r requirements.txt
export GROQ_API_KEY=your_key_here
PYTHONPATH=src uvicorn askz.api:app --port 8000
```

Then open http://localhost:8000/widget/demo.html

#### Deployment

The assistant runs as a FastAPI service with /chat and /health endpoints, so it can be hosted on any server that runs Python. A website can add the chat button with one line:

```html
<script src="https://your-server/widget/askz-widget.js"></script>
```

Run with Docker:

```bash
export GROQ_API_KEY=your_key_here
docker compose up --build
```

GitHub Actions runs lint and tests on every push.

Demo video

[Watch the demo](https://www.linkedin.com/posts/alishbashafiq332_ai-machinelearning-rag-ugcPost-7543008547463176192-luWz/?utm_source=share&utm_medium=member_android&rcm=ACoAAGszUacB-GFYRDd1MwsVckAjo5Jj7iGyec4)
