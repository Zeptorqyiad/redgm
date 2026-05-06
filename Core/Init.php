<?php

use App\Extensions\Catalog\Price\PriceManager;
use App\Extensions\Catalog\Price\SaleProxy;
use App\Extensions\Catalog2\Model\Product;
use App\Layout\LayoutManager;
use Simflex\Auth\Auth\BasicAuthMiddleware;
use Simflex\Auth\Auth\Chain;
use Simflex\Auth\Auth\CookieMiddleware;
use Simflex\Auth\Auth\SessionMiddleware;
use Simflex\Auth\Bootstrap;
use Simflex\Core\Container;
use Simflex\Core\Core;
use Simflex\Core\EventManager;
use Simflex\Core\Factory;
use Simflex\Core\Log;
use Simflex\Core\Logger\FileLogger;
use Simflex\Core\Page;

class Init
{

    /**
     * @return Core
     */
    public static function _()
    {
        static::setTimezone();
        require_once SF_ROOT_PATH . '/vendor/autoload.php';
        static::loadEnv();
        require_once SF_ROOT_PATH . '/functions.php';
        static::setSessionParams();
        static::startDebug();
        static::startSession();
        static::setCharset();
        static::loadConfig();
        static::initServices();

        // init loggers
        if (Container::getConfig()::$devMode) {
            Log::addLogger(Container::get('debugbar')->getMessages());
            Container::getConfig()::$logPath = $_SERVER['DOCUMENT_ROOT'] . '/uf/log';
        }

        Log::addLogger(new FileLogger());

        // init page
        if (SF_LOCATION_ADMIN == SF_LOCATION) {
            Container::set('page', new \Simflex\Admin\Page());
            Container::set('core', \Simflex\Admin\Core::class);
        } elseif (SF_LOCATION_API == SF_LOCATION || SF_LOCATION_SITE == SF_LOCATION) {
            Container::set('page', new Page());
            Container::set('core', Core::class);
        }

        // setup class overrides
        static::setupOverrides();
        static::setAuthHandler();

        if (SF_LOCATION != SF_LOCATION_CLI) {


            Container::getCore()::init();
            Container::getPage()::init();
            LayoutManager::init();
        }

        return Container::getCore();
    }

    protected static function setupOverrides()
    {
        $factory = Container::getFactory();


    }

    protected static function loadConfig()
    {
        require_once SF_ROOT_PATH . '/config.php';
        Config::load();
        Container::set('config', new Config());
    }

    protected static function initServices()
    {
        $services = include Container::getConfig()::$servicesFile;
        foreach ($services as $service) {
            Container::set($service::getServiceName(), new $service());
        }

        $events = include Container::getConfig()::$eventsFile;

        $eventManager = Container::getEvents();
        $eventManager->subscribeAll($events);
    }

    protected static function loadEnv()
    {
        $dotenv = Dotenv\Dotenv::createImmutable(SF_ROOT_PATH);
        $dotenv->safeLoad();
    }

    protected static function setAuthHandler()
    {
        Container::setAuthHandler(function () {
            Bootstrap::authByMiddlewareChain(
                (new Chain([
                    new SessionMiddleware(),
                    new CookieMiddleware(),
                    new BasicAuthMiddleware(),
                ]))
            // You can change base user model for auth
//            ->setUserModelClass(YourUser::class)
            );
        });
    }

    public static function loadConstants()
    {
        require_once __DIR__ . '/../vendor/glushkovds/simflex/src/constants.php';
        require_once __DIR__ . '/../constants.php';
    }

    protected static function setTimezone()
    {
        date_default_timezone_set('Asia/Yekaterinburg');
    }

    /**
     * One session for all subdomains
     */
    protected static function setSessionParams()
    {
        if (\Simflex\Core\Config::$subdomainOneSession) {
            $baseDomain = implode('.', array_slice(explode('.', $_SERVER['HTTP_HOST']), 1));
            session_set_cookie_params(0, '/', ".$baseDomain");
        }
    }

    protected static function startDebug()
    {
        $_ENV['start'] = ['time' => microtime(true), 'memory' => memory_get_usage()];
    }

    protected static function startSession()
    {
        session_start();
    }

    protected static function setCharset()
    {
        ini_set('default_charset', 'UTF-8');
    }

}