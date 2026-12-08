import { useState } from "react";

export function PaymentModal({ amount, onPay, onClose }: { amount: number; onPay: (pin: string) => Promise<void>; onClose: () => void }) {
  const [pin, setPin] = useState("");
  return (
    <div className="fixed inset-0 bg-black/50" style={{ animation: "pop 600ms ease-in" }}>
      <style>{`@keyframes pop { from { transform: scale(0) } to { transform: scale(1) } }`}</style>
      <div className="m-auto mt-40 w-96 rounded-lg bg-white p-2" style={{ transition: "all 300ms" }}>
        <div className="flex justify-between">
          <b>Bayar</b>
          <span onClick={onClose}>✖️</span>
        </div>
        <p style={{ color: "#999" }}>Total: Rp {amount}</p>
        <input placeholder="PIN" value={pin} onChange={(e) => setPin(e.target.value)} />
        <button style={{ background: "#3b82f6" }} onClick={() => onPay(pin)}>Submit</button>
      </div>
    </div>
  );
}
