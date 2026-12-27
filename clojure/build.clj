(ns build
  (:require [clojure.tools.build.api :as b]
            [deps-deploy.deps-deploy :as dd]))

(def lib 'net.clojars.ellolt/appliance-cost)
(def version "1.0.0")
(def class-dir "target/classes")
(def jar-file (format "target/%s-%s.jar" (name lib) version))

(defn jar [_]
  (b/delete {:path "target"})
  (b/write-pom {:class-dir class-dir
                :lib lib
                :version version
                :basis (b/create-basis {:project "deps.edn"})
                :src-dirs ["src"]
                :scm {:url "https://github.com/ello-lithuania/appliance-cost"
                      :connection "scm:git:https://github.com/ello-lithuania/appliance-cost.git"
                      :tag (str "clojure-v" version)}
                :pom-data [[:description "Electricity use and running cost of home appliances"]
                           [:url "https://buiciai.lt/"]
                           [:licenses [:license [:name "MIT"] [:url "https://opensource.org/license/mit"]]]
                           [:developers [:developer [:name "Justas Arbatauskis"]]]
                           [:organization [:name "buiciai.lt"] [:url "https://buiciai.lt/"]]]})
  (b/copy-dir {:src-dirs ["src"] :target-dir class-dir})
  (b/copy-file {:src "LICENSE" :target (str class-dir "/META-INF/LICENSE")})
  (b/jar {:class-dir class-dir :jar-file jar-file}))

(defn deploy [_]
  (jar nil)
  (dd/deploy {:installer :remote
              :artifact (b/resolve-path jar-file)
              :pom-file (b/pom-path {:lib lib :class-dir class-dir})}))
