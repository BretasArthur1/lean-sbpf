def fibLoop (n a b : UInt64) : UInt64 :=
  if _h : n = 0 then a else fibLoop (n - 1) b (a + b)
termination_by n.toNat
decreasing_by
  have h1 : n.toNat ≠ 0 := by
    intro h2; exact _h (UInt64.toNat_inj.mp (by simp [h2]))
  rw [UInt64.toNat_sub_of_le]
  · simp; omega
  · exact UInt64.le_iff_toNat_le.mpr (by simp; omega)

def fib (n : UInt64) : UInt64 := fibLoop n 0 1

-- fib 94 doesn't fit in UInt64 
#guard (fib 93).toNat + (fib 92).toNat ≥ UInt64.size

-- struct for the input buffer for an instruction with no accounts 
structure Input where
  dataLen : UInt64
  n : UInt64
  expected : UInt64

@[export entrypoint]
def entrypoint (input : Input) : UInt64 :=
  if input.dataLen != 16 then 1                -- malformed instruction data
  else if input.n > 93 then 2                  -- fib(n) overflows u64
  else if fib input.n == input.expected then 0
  else 3                                       -- fib(n) != expected
