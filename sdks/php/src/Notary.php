<?php

declare(strict_types=1);

namespace B4N1\Notary;

require_once __DIR__ . '/Resolver.php';

/**
 * b4n1-notary SDK — authorship integrity and sealing.
 *
 * Thin PHP wrapper around the b4n1-notary binary. The engine is fetched from
 * the versioned GitHub release, verified by SHA-256 and cached.
 * Override: B4N1_NOTARY_BIN=/path/to/b4n1-notary (legacy B4N1NOTARY_BIN_PATH)
 */
final class Client
{
    public const SDK_VERSION = '0.2.6';

    private string $binary;

    public function __construct(?string $binaryPath = null)
    {
        $binary = $binaryPath ?? self::resolveBinary();
        if ($binary === null) {
            throw new \RuntimeException(
                'b4n1-notary binary not found. Set B4N1_NOTARY_BIN or allow the release resolver to fetch the engine.'
            );
        }
        $this->binary = $binary;
    }

    /**
     * Ruta del motor: resolveBinary sale de B4N1_<CRATE>_BIN (o su alias de
     * ruta) o del asset del release, verificado y cacheado. Sin bin/ empotrado
     * ni adivinar por PATH: un motor que nadie verifico no se usa.
     */
    public static function resolveBinary(): ?string
    {
        return Resolver::binaryPath();
    }

    /** @param list<string> $args */
    private function run(array $args): array
    {
        $descriptors = [1 => ['pipe', 'w'], 2 => ['pipe', 'w']];
        $process = proc_open(array_merge([$this->binary], $args), $descriptors, $pipes);
        if (!is_resource($process)) {
            throw new \RuntimeException('could not start b4n1-notary');
        }
        $stdout = stream_get_contents($pipes[1]) ?: '';
        $stderr = stream_get_contents($pipes[2]) ?: '';
        fclose($pipes[1]);
        fclose($pipes[2]);
        $code = proc_close($process);
        return ['exit_code' => $code, 'stdout' => $stdout, 'stderr' => $stderr, 'ok' => $code === 0];
    }

    public function stamp(string $path = '.', ?string $identity = null): array
    {
        $args = ['stamp', '--path', $path];
        if ($identity !== null) {
            $args[] = '--identity';
            $args[] = $identity;
        }
        return $this->run($args);
    }

    public function verify(string $path, string $proof): array
    {
        return $this->run(['verify', '--path', $path, '--proof', $proof]);
    }

    public function verifyOts(string $path, string $proof, bool $checkCalendar = false, ?string $header = null): array
    {
        $args = ['verify-ots', '--path', $path, '--proof', $proof];
        if ($checkCalendar) {
            $args[] = '--check-calendar';
        }
        if ($header !== null) {
            $args[] = '--header';
            $args[] = $header;
        }
        return $this->run($args);
    }

    public function history(string $path = '.'): array
    {
        return $this->run(['history', '--path', $path]);
    }

    public function license(?string $action = null, ?string $key = null, bool $json = false): array
    {
        $args = ['license'];
        if ($action !== null) {
            $args[] = $action;
        }
        if ($key !== null) {
            $args[] = $key;
        }
        if ($json) {
            $args[] = '--json';
        }
        return $this->run($args);
    }
}
