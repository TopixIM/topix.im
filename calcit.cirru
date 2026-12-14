
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |respo-ui.calcit/ |reel.calcit/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'Project $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Project (:title String) (:about String) (:url String) (:demo String)
          :examples $ []
          :schema $ quote StructDef
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel on-control!)
            let
                store $ :store reel
                states store.:states
              div
                {} $ :class-name css/global
                div
                  {} (:class-name css/center)
                    :style $ {} $ :height 320
                  div
                    {} $ :class-name css/row-center
                    <> |Topi $ {} (:font-size 64)
                      :font-family $ str "|Gill Sans," ui/font-fancy
                      :font-weight 100
                      :color $ hsl 240 80 90
                    div $ {} $ :class-name (str-spaced |logo-spin style-logo-spin)
                div
                  {} (:class-name css/row-center)
                    :style $ {} (:font-size 16)
                      :color $ hsl 0 0 80
                  <> "|Sharing topics over the wire!"
                  space-x 8
                  a $ {} (:href |https://github.com/TopixIM/) (:inner-text |TopixIM)
                div $ {} $ :style
                  {} $ :height 32
                render-projects projects
                div $ {} $ :style
                  {} $ :height 200
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control!
                  , None
          :examples $ []
          :schema $ quote $ Fn (reel.typed/State app.schema/Op app.schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :state
        'projects $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def projects
            []
              Project :title |Copyboard :about "|Collaborative copyboard" :url |https://github.com/TopixIM/copyboard :demo |http://repo.topix.im/copyboard
              Project :title |Timegrass :about "|Another Todolist app" :url |https://github.com/TopixIM/timegrass :demo |http://timegrass.topix.im
              Project :title |Impatiens :about "|A very tiny chatroom app." :url |https://github.com/TopixIM/impatiens :demo |http://impatiens.topix.im
              Project :title |Woodenlist :about "|Personal todolist in realtime" :url |https://github.com/TopixIM/woodenlist :demo |http://wood.topix.im
              Project :title |Pumila :about "|Personal emotion records" :url |https://github.com/TopixIM/pumila :demo |http://pumila.topix.im
              Project :title |Tabletwo :about "|Collabrative markdown drafter" :url |https://github.com/TopixIM/tabletwo :demo |http://tabletwo.topix.im/
              Project :title |Befunge :about "|Collaborative Befunge playground" :url |https://github.com/TopixIM/befunge :demo |http://repo.topix.im/befunge
              Project :title |Checklist :about "|Collaborative checklist" :url |https://github.com/TopixIM/checklist :demo |http://repo.topix.im/checklist
              Project :title |Daily :about "|An app for repeating several tasks everyday" :url |https://github.com/TopixIM/daily :demo |http://repo.topix.im/daily
              Project :title |Copycat :about "|Copy/paste toolkits" :url |https://github.com/TopixIM/copycat :demo |http://repo.topix.im/copycat/
              Project :title |Timedrops :about "|Time records" :url |https://github.com/TopixIM/timedrops :demo |http://repo.topix.im/timedrops/
          :examples $ []
          :schema $ quote $ List Project
        'render-projects $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-projects (items)
            keyed->
              {} (:class-name css/row)
                :style $ {} (:flex-wrap :wrap) (:justify-content :center)
              -> items $ map-indexed $ fn (idx item)
                hint-fn $ Fn Number Project $ -> respo.schema/ChildPair
                keyed-element idx $ div
                  {} $ :class-name $ str-spaced css/row style-project
                  div
                    {}
                      :class-name $ str-spaced css/row-center css/font-fancy!
                      :style $ {} $ :font-size 20
                    a $ {}
                      :href $ :demo item
                      :target |_self
                      :style $ {} $ :text-decoration :none
                      :inner-text $ :title item
                    space-x 8
                    a $ {}
                      :href $ :url item
                      :target |_blank
                      :style $ {} (:text-decoration :none) (:font-size 12)
                      :inner-text |[git]
                  space-x 8
                  <> (:about item)
                    {} $ :color $ hsl 0 0 70
          :examples $ []
          :schema $ quote $ Fn (List Project) (-> respo.schema/Element)
        'style-logo-spin $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-logo-spin
            {} $ |& $ {} (:margin-left -10)
              :background-image $ str "|url(http://cdn.tiye.me/logo/topix.png)"
              :background-size :cover
              :width 160
              :height 160
              :display :inline-block
              :opacity 0.8
          :examples $ []
          :schema $ quote String
        'style-project $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstyle style-project
            {} $ |& $ {}
              :border $ str "|1px solid " $ hsl 180 80 94
              :padding "|8px 16px"
              :margin 20
              :width 360
              :align-items :center
          :examples $ []
          :schema $ quote String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            respo-ui.core :refer $ hsl
            respo-ui.core :as ui
            respo.css :refer $ defstyle
            respo-ui.css :as css
            respo.core :refer $ defcomp >> keyed-> keyed-element <> a div button textarea span
            respo.comp.space :refer $ space-x
            reel.comp.reel :refer $ comp-typed-reel
            respo.util.list :refer $ map-with-idx
            app.config :refer $ dev?
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main.css) (:cdn-url |http://cdn.tiye.me/topix-im/) (:cdn-folder |tiye.me:cdn/topix-im) (:title |Topix) (:icon |http://cdn.tiye.me/logo/topix.png) (:storage-key |topix.im) (:upload-folder |tiye.me:repo/TopixIM/topix.im/)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel
            typed/State :base schema/store :store schema/store :records ([]) :pointer None :stopped? false :display? false :merged? false
          :examples $ []
          :schema $ quote $ Ref (typed/State schema/Op schema/Store)
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            reset! *reel $ typed/record-op updater @*reel op (generate-id!) (host/now-ms)
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'hud-notify! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn hud-notify! (kind msg)
            let
                notify! $ js-cast hud! $ Fn String String (-> Unit) (:features :js-ffi)
              notify! kind msg
              , &unit
          :examples $ []
          :schema $ quote $ Fn String String (-> Unit) (:features :js-ffi)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            match
              storage-get $
                get config/site :storage-key
                , .unwrap
              (:some raw)
                dispatch! $ schema/Op :hydrate-storage $ schema/parse-store-edn raw
              (:none) &unit
            render-app!
            add-watch! *reel :changes $ fn (reel previous) (render-app!)
            listen-devtools! |a on-control!
            set-before-unload! $ fn (event) (persist-storage!)
            set-interval! persist-storage! 60000
            println "|App started."
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mount-target ()
            match (respo-browser/query-selector |.app)
              (:some element) element
              (:none) (raise "|Missing .app mount element")
          :examples $ []
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'on-control! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-control! (control)
            reset! *reel $ typed/apply-control updater @*reel control
            , &unit
          :examples $ []
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'persist-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persist-storage! ()
            storage-set!
                get config/site :storage-key
                , .unwrap
              format-cirru-edn $ :store @*reel
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (remove-watch! *reel :changes) (clear-cache!)
                add-watch! *reel :changes $ fn (reel prev) (render-app!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                hud-notify! |ok~ |Ok
              hud-notify! |error $ str build-errors
            println "|Reload finished"
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with! (mount-target)
              fn () $ comp-container @*reel on-control!
              , dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'repeat! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn repeat! (duration callback)
            set-timeout!
              fn () (callback) (repeat! duration callback) &unit
              * 1000 duration
          :examples $ []
          :schema $ quote $ Fn Number
            Fn $ -> Unit
            -> Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            respo.core :refer $ render-with! clear-cache!
            app.comp.container :refer $ comp-container
            app.updater :refer $ updater
            app.schema :as schema
            reel.util :refer $ listen-devtools!
            reel.typed :as typed
            app.config :as config
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
            js-ffi.browser :refer $ set-before-unload! set-interval! set-timeout! storage-get storage-set!
            js-ffi.shared :as host
            respo.ffi.browser :as respo-browser
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) StateValue
            :content String
            :hydrate-storage app.schema/Store
          :examples $ []
          :schema $ quote EnumDef
        'StateValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion StateValue Bool Number String Tag (List StateValue) (Map respo.schema/CoordKey StateValue)
          :examples $ []
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey StateValue
            :content String
          :examples $ []
          :schema $ quote StructDef
        'config $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def config
            {} $ :storage |workflow
          :examples $ []
          :schema $ quote $ Map Tag String
        'normalize-store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-store (data)
            match (try-struct->map data)
              (:some fields)
                struct-match data
                  Store store $ match (struct-definition store)
                    (:some definition)
                      if (identical? definition Store) store $ decode-map-as fields 'app.schema/Store
                    (:none) (raise "|Expected nominal Topix Store")
                  _ other $ decode-map-as fields 'app.schema/Store
              (:none) (decode-map-as data 'app.schema/Store)
          :examples $ []
          :schema $ quote $ Fn T (-> Store) (:generics T) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |legacy-map-and-store-roundtrip)
            :code $ quote $ let
                legacy $ {}
                  :states $ {} $ :reel
                    {} $ :data |kept
                  :content |saved
                store $ normalize-store legacy
                restored $ parse-store-edn $ format-cirru-edn store
                restored-legacy $ parse-store-edn $ format-cirru-edn legacy
              assert= store.:content |saved
              assert= store.:states $ {} $ :reel
                {} $ :data |kept
              assert= restored store
              assert= restored-legacy store
              assert= (normalize-store store) store
              assert=
                identical? (normalize-store store) store
                , true
        'parse-store-edn $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn parse-store-edn (raw)
            match (try-parse-cirru-edn-as raw Store)
              (:ok parsed) parsed
              (:err _)
                match
                  try-parse-cirru-edn-as raw $ Map Tag StateValue
                  (:ok legacy) (normalize-store legacy)
                  (:err msg) (raise msg)
          :examples $ []
          :schema $ quote $ Fn String (-> Store)
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :states ({}) :content |
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor state)
                app.schema/Store :states
                  decode-map-as (update-state-tree store.:states cursor state) (Map respo.schema/CoordKey app.schema/StateValue)
                  , :content store.:content
              (:content content) (assoc store :content content)
              (:hydrate-storage data) data
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store)
          :tests $ [] $ %{} 'TestEntry (:name |content-cursor-and-hydration)
            :code $ quote $ let
                initial $ app.schema/Store :states ({}) :content |
                changed $ updater initial (app.schema/Op :content |hello) |op 0
                cursor-state $ {} $ :display? true
                cursor-updated $ updater changed
                  app.schema/Op :states ([]) cursor-state
                  , |op2 1
              assert= changed.:content |hello
              assert=
                .unwrap $ get cursor-updated.:states :data
                , cursor-state
              assert= cursor-updated.:content |hello
              assert=
                updater initial (app.schema/Op :hydrate-storage changed) |op3 2
                , changed
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ respo.cursor :refer $ update-state-tree
