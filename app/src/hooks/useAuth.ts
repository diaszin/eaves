import { useSession } from "./useSession";

interface AuthProfile {
  sub: number;
  profile: {
    name: string;
    role: string;
  };
}

export function useAuth(): AuthProfile | null {
  const session = useSession();

  if (!session.session && !session.isAuthenticated) {
    return null;
  }

  const payload = session.session as any;
  console.log(payload);

  return {
    sub: payload["sub"],
    profile: {
      name: payload["profile"]["fullname"],
      role: payload["profile"]["role"],
    },
  };
}
