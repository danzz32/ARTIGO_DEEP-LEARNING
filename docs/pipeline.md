# Pipeline do projeto (Mermaid; mesma estrutura da Figura 1 do artigo)

```mermaid
flowchart LR
  D[HumAID - Hugging Face, 10 classes] --> S[Splits fixos treino/val/teste]
  S --> C[Verificação de vazamento]
  S --> B[Baseline TF-IDF + RL]
  S --> F1[Ajuste fino padrão DistilBERT]
  C --> M[Pré-treino MLM nos tweets de treino]
  M --> F2[Ajuste fino com adaptação TAPT]
  B --> E[F1 macro/ponderado, por classe]
  F1 --> P[Predições do teste, 3 sementes]
  F2 --> P
  P --> E
  P --> BS[Bootstrap pareado, IC 95%]
```
