# Move Voting

Простий приклад голосування на Move.  

## Можливості
- `init(account, names)` — створює список кандидатів (імена як `vector<u8>`).
- `vote(account, index)` — голос за кандидата з певним індексом.
- `get_votes(account, index)` — повертає кількість голосів.
- `get_name(account, index)` — повертає ім'я кандидата.

## Використання
```bash
# Зібрати
move build

# Опублікувати
move sandbox publish
