#[cfg(test)]
mod tests {
    use mollusk_svm::{Mollusk, result::Check};
    use solana_instruction::Instruction;

    #[test]
    pub fn fib() {
        let mollusk = Mollusk::new(&[2u8; 32].into(), "./target/deploy/fib");
        let data = [69u64.to_le_bytes(), 117669030460994u64.to_le_bytes()].concat(); // n = 69, expected fib(69) = 117669030460994
        mollusk.process_and_validate_instruction(&Instruction {
            program_id: [2u8; 32].into(),
            accounts: vec![],
            data,
        }, &vec![], &[
            Check::success()
        ]);
    }
}
