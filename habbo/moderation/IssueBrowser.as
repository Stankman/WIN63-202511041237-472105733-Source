package com.sulake.habbo.moderation
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class IssueBrowser
   {
      
      private const MY_ISSUES:String = "my_issues";
      
      private const OPEN_ISSUES:String = "open_issues";
      
      private const PICKED_ISSUES:String = "picked_issues";
      
      private const CLOSED_ISSUES:String = "closed_issues";
      
      private var _SafeStr_8213:IssueManager;
      
      private var _windowManager:_SafeCls_4295;
      
      private var _assets:_SafeCls_55;
      
      private var _window:_SafeCls_6138;
      
      private var _tabContext:ITabContextWindow;
      
      private var _SafeStr_7209:IIssueBrowserView;
      
      private var _SafeStr_9451:IIssueBrowserView;
      
      private var _SafeStr_9811:IIssueBrowserView;
      
      private var _SafeStr_9726:PickedIssuesView;
      
      public function IssueBrowser(param1:IssueManager, param2:_SafeCls_4295, param3:_SafeCls_55)
      {
         super();
         _SafeStr_8213 = param1;
         _windowManager = param2;
         _assets = param3;
      }
      
      public function get windowManager() : _SafeCls_4295
      {
         return _windowManager;
      }
      
      public function get assets() : _SafeCls_55
      {
         return _assets;
      }
      
      public function get issueManager() : IssueManager
      {
         return _SafeStr_8213;
      }
      
      public function show() : void
      {
         if(_window == null)
         {
            createMainFrame();
         }
         _window.visible = true;
         _window.activate();
         update();
      }
      
      public function isOpen() : Boolean
      {
         return _window != null && Boolean(_window.visible);
      }
      
      private function createMainFrame() : void
      {
         if(_window == null)
         {
            _window = createWindow("issue_browser_xml") as _SafeCls_6138;
            if(_window == null)
            {
               return;
            }
            var _loc1_:_SafeCls_5959 = _window.desktop;
            _window.x = null.width / 2 - _window.width / 2;
            _window.y = null.height / 2 - _window.height / 2;
            var _loc5_:_SafeCls_5959 = _window.findChildByTag("close");
            if(_loc5_ != null)
            {
               null.addEventListener("WME_CLICK",onClose);
            }
            var _loc6_:_SafeCls_5959 = _window.findChildByName("auto_pick");
            if(_loc6_ != null)
            {
               null.addEventListener("WME_CLICK",onAutoPick);
            }
            _tabContext = _window.findChildByName("tab_context") as ITabContextWindow;
            var _loc4_:int = 0;
            while(0 < _tabContext.numTabItems)
            {
               var _loc2_:ITabButtonWindow = _tabContext.getTabItemAt(0);
               null.addEventListener("WE_SELECTED",onTabSelected);
               _loc4_++;
            }
            _SafeStr_9451 = new MyIssuesView(issueManager,this,_window.findChildByName("my_issues_prototype") as _SafeCls_5986);
            _SafeStr_9811 = new OpenIssuesView(issueManager,this,_window.findChildByName("open_issues_prototype") as _SafeCls_5986);
            _SafeStr_9726 = new PickedIssuesView(issueManager,this,_window.findChildByName("picked_issues_prototype") as _SafeCls_5986);
         }
         _tabContext = _window.findChildByName("tab_context") as ITabContextWindow;
         if(_tabContext == null || _tabContext.container == null)
         {
            return;
         }
         var _loc3_:ISelectableWindow = _tabContext.selector.getSelectableByName("open_issues");
         _tabContext.selector.setSelected(_loc3_);
      }
      
      private function selectView(param1:String) : void
      {
         var _loc2_:IIssueBrowserView = getView(param1);
         if(_SafeStr_7209 == _loc2_)
         {
            return;
         }
         if(_SafeStr_7209 != null)
         {
            _SafeStr_7209.visible = false;
         }
         _SafeStr_7209 = _loc2_;
         if(_SafeStr_7209 == null)
         {
            return;
         }
         _SafeStr_7209.view.width = _tabContext.container.width;
         _SafeStr_7209.view.height = _tabContext.container.height;
         _SafeStr_7209.visible = true;
         _SafeStr_7209.update();
      }
      
      private function getView(param1:String) : IIssueBrowserView
      {
         switch(param1)
         {
            case "my_issues":
               return _SafeStr_9451;
            case "open_issues":
               return _SafeStr_9811;
            case "picked_issues":
               return _SafeStr_9726;
            default:
               return null;
         }
      }
      
      private function onTabSelected(param1:_SafeCls_5966) : void
      {
         if(param1 == null || param1.window == null)
         {
            return;
         }
         selectView(param1.window.name);
      }
      
      public function update() : void
      {
         if(_window == null || !_window.visible)
         {
            return;
         }
         if(_SafeStr_7209 == null)
         {
            return;
         }
         _SafeStr_7209.update();
      }
      
      public function createWindow(param1:String) : _SafeCls_5959
      {
         if(_windowManager == null || _assets == null)
         {
            return null;
         }
         var _loc2_:XmlAsset = _assets.getAssetByName(param1) as XmlAsset;
         if(_loc2_ == null || _loc2_.content == null)
         {
            return null;
         }
         return _windowManager.buildFromXML(_loc2_.content as XML);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _window.visible = false;
      }
      
      private function onAutoPick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_8213 != null)
         {
            _SafeStr_8213.autoPick("issue browser pick next");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_7209 = "_-m1r"
 * @identifier _SafeStr_8213 = "_-Xs"
 * @identifier _SafeStr_9451 = "_-G2g"
 * @identifier _SafeStr_9726 = "_-B1q"
 * @identifier _SafeStr_9811 = "_-aQ"
 */
