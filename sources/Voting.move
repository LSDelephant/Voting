module Voting::Voting {
    use std::signer;
    use std::vector;

    /// Кандидат у голосуванні
    struct Candidate has store {
        name: vector<u8>,
        votes: u64,
    }

    /// Список кандидатів у глобальному стані
    struct VotingBox has key {
        candidates: vector<Candidate>,
    }

    /// Ініціалізувати голосування з набором кандидатів
    public entry fun init(account: &signer, names: vector<vector<u8>>) {
        let mut_candidates = vector::empty<Candidate>();
        let n = vector::length(&names);
        let mut i = 0;
        while (i < n) {
            let name = *vector::borrow(&names, i);
            vector::push_back(&mut mut_candidates, Candidate { name, votes: 0 });
            i = i + 1;
        };
        move_to(account, VotingBox { candidates: mut_candidates });
    }

    /// Проголосувати за кандидата по індексу
    public entry fun vote(account: &signer, index: u64) acquires VotingBox {
        let box = borrow_global_mut<VotingBox>(signer::address_of(account));
        let cand = vector::borrow_mut(&mut box.candidates, index);
        cand.votes = cand.votes + 1;
    }

    /// Отримати кількість голосів за кандидата
    public fun get_votes(account: &signer, index: u64): u64 acquires VotingBox {
        let box = borrow_global<VotingBox>(signer::address_of(account));
        vector::borrow(&box.candidates, index).votes
    }

    /// Отримати ім'я кандидата
    public fun get_name(account: &signer, index: u64): vector<u8> acquires VotingBox {
        let box = borrow_global<VotingBox>(signer::address_of(account));
        vector::borrow(&box.candidates, index).name
    }
}
