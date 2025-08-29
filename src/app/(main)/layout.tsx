import { AuthButton } from "@/components/auth/auth-button";
import { DeployButton } from "@/components/auth/deploy-button";
import { EnvVarWarning } from "@/components/auth/env-var-warning";
import { hasEnvVars } from "@/lib/utils";
import Link from "next/link";
import ThemeToggle from "../../components/theme/theme-toggle";

type Props = {
  children: React.ReactNode;
};

export default function MainLayout({ children }: Props) {
  return (
    <div className="h-screen flex flex-col">
      <nav className="w-full flex justify-center border-b border-b-foreground/10 h-16">
        {/* <div className="relative w-full">
          <Navbar01  />
        </div> */}
        <div className="w-full max-w-5xl flex justify-between items-center p-3 px-5 text-sm">
          <div className="flex gap-5 items-center font-semibold">
            <Link href={"/"}>Asset Index</Link>
            <div className="flex items-center gap-2">
              <DeployButton />
            </div>
          </div>
          {!hasEnvVars ? <EnvVarWarning /> : <AuthButton />}
        </div>
      </nav>

      <main className="flex-1 w-full flex flex-col items-center overflow-y-auto">
        <div className="flex-1 flex flex-col gap-20 max-w-5xl p-5 py-20 w-full">
          {children}
        </div>
      </main>

      <footer className="w-full flex items-center justify-center border-t mx-auto text-center text-xs gap-8 py-16">
        <p>
          Powered by{" "}
          <a
            href="https://github.com/time1043"
            target="_blank"
            className="font-bold hover:underline"
            rel="noreferrer"
          >
            Oswin
          </a>
        </p>
        <ThemeToggle />
      </footer>
    </div>
  );
}
