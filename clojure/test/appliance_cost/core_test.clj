(ns appliance-cost.core-test
  (:require [clojure.test :refer [deftest is]]
            [appliance-cost.core :as a]))

(defn- near? [a b] (< (abs (- a b)) 1e-7))

(deftest energy
  (is (near? 3 (a/energy-kwh 2000 1.5)))
  (is (near? 8 (a/energy-kwh 1000 10 {:duty 40 :quantity 2}))))

(deftest costs
  (let [s (a/summary 3.0 0.25)]
    (is (near? 3 (get-in s [:day :kwh])))
    (is (near? 21 (get-in s [:week :kwh])))
    (is (near? 91.25 (get-in s [:month :kwh])))
    (is (near? 1095 (get-in s [:year :kwh])))
    (is (near? 273.75 (get-in s [:year :cost]))))
  (is (near? 182.5 (get-in (a/summary 1 1 3.5) [:year :kwh]))))

(deftest limits
  (doseq [bad [[-1 1] [1 25] [1 -1] [##NaN 1] [1 1 {:duty 101}] [1 1 {:quantity -1}]]]
    (is (thrown? clojure.lang.ExceptionInfo (apply a/energy-kwh bad)) (str bad)))
  (is (thrown? clojure.lang.ExceptionInfo (a/summary 1 -1)))
  (is (thrown? clojure.lang.ExceptionInfo (a/summary 1 1 8))))

(deftest payback
  (is (near? 3 (a/payback-years 90 30)))
  (is (nil? (a/payback-years 90 0))))
