import { useEffect, useRef, type ReactNode } from 'react';
import { X } from 'lucide-react';
import { iconButton } from '../ui/styles';

interface AdminDialogProps {
  title: string;
  busy?: boolean;
  wide?: boolean;
  onClose: () => void;
  children: ReactNode;
}

export default function AdminDialog({ title, busy = false, wide = false, onClose, children }: AdminDialogProps) {
  const dialog = useRef<HTMLDialogElement>(null);

  useEffect(() => {
    const element = dialog.current;
    const origin = document.activeElement instanceof HTMLElement ? document.activeElement : null;
    const previousOverflow = document.body.style.overflow;
    element?.showModal();
    document.body.style.overflow = 'hidden';
    return () => {
      element?.close();
      document.body.style.overflow = previousOverflow;
      if (origin?.isConnected) origin.focus();
    };
  }, []);

  return (
    <dialog ref={dialog} aria-label={title} aria-busy={busy}
      onCancel={event => { event.preventDefault(); if (!busy) onClose(); }}
      className={`m-auto max-h-[calc(100dvh-2rem)] w-[calc(100%-2rem)] overflow-y-auto overscroll-contain rounded-2xl bg-white p-0 text-ink-deep shadow-2xl transition-[opacity,scale] duration-200 ease-out backdrop:bg-ink-deep/40 backdrop:backdrop-blur-sm starting:open:scale-95 starting:open:opacity-0 motion-reduce:transition-none ${wide ? 'max-w-2xl' : 'max-w-md'}`}>
      <div className="sticky top-0 z-10 flex items-center justify-between gap-4 bg-white py-3 pl-5 pr-3">
        <h2 className="text-lg font-semibold">{title}</h2>
        <button type="button" aria-label="Cerrar ventana" disabled={busy} onClick={onClose} className={`${iconButton} bg-surface-muted hover:text-primary`}><X aria-hidden="true" className="size-5" /></button>
      </div>
      <div className="px-5 pb-5">{children}</div>
    </dialog>
  );
}
