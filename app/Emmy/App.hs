{-# LANGUAGE TypeOperators #-}
{-# LANGUAGE DataKinds #-}
module Emmy.App
( mainFn
) where

import Servant.API( PlainText, type (:>), Get )
import Servant.Server (serve, Server, Application)
import Servant ( Proxy(..) )
import Network.Wai.Handler.Warp (run)

type HealthAPI = "health" :> Get '[PlainText] String

server1 :: Server HealthAPI
server1 = return "OK"

healthAPI :: Proxy HealthAPI
healthAPI = Proxy

app1 :: Application
app1 = serve healthAPI server1

mainFn :: IO ()
mainFn = run 8000 app1
