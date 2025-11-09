package com.sulake.habbo.roomevents.wired_menu.tabs
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   
   public class WiredMenuDefaultTab implements _SafeCls_6198
   {
      
      private var _SafeStr_2472:Boolean = false;
      
      private var _SafeStr_2452:WiredMenuController;
      
      private var _container:_SafeCls_5986;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_7283:Boolean;
      
      private var _SafeStr_7287:Boolean;
      
      private var _SafeStr_7942:Boolean;
      
      public function WiredMenuDefaultTab(param1:WiredMenuController, param2:_SafeCls_5986)
      {
         super();
         _SafeStr_2452 = param1;
         _container = param2;
         _messageEvents = new Vector.<IMessageEvent>(0);
         var _loc3_:_SafeCls_75 = this as _SafeCls_75;
         if(_loc3_ != null)
         {
            param1.context.registerUpdateReceiver(_loc3_,1);
         }
      }
      
      public function setTabActive() : void
      {
         _SafeStr_7283 = true;
      }
      
      public function setTabInactive() : void
      {
         _SafeStr_7283 = false;
      }
      
      public function startViewing() : void
      {
         _SafeStr_7287 = true;
      }
      
      public function stopViewing() : void
      {
         _SafeStr_7287 = false;
         if(_SafeStr_7942)
         {
            _SafeStr_2452.view.loadingContainer.visible = false;
         }
      }
      
      protected function updateLoadingState() : void
      {
         var _loc1_:Boolean = isDataReady();
         if(_SafeStr_7942 && _loc1_)
         {
            initializeInterface();
         }
         _SafeStr_7942 = !_loc1_;
         var _loc2_:_SafeCls_5986 = _SafeStr_2452.view.loadingContainer;
         if(_SafeStr_7287 && _loc2_.visible != _SafeStr_7942)
         {
            _loc2_.visible = _SafeStr_7942;
            controller.view.window.caption = controller.localizationManager.getLocalization(_SafeStr_7942 ? "wiredmenu.title.loading" : "wiredmenu.title");
         }
      }
      
      protected function isDataReady() : Boolean
      {
         return true;
      }
      
      protected function initializeInterface() : void
      {
      }
      
      public function get controller() : WiredMenuController
      {
         return _SafeStr_2452;
      }
      
      protected function get localization() : _SafeCls_52
      {
         return _SafeStr_2452.localizationManager;
      }
      
      protected function loc(param1:String) : String
      {
         return localization.getLocalization(param1,"");
      }
      
      public function get container() : _SafeCls_5986
      {
         return _container;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_7283;
      }
      
      public function get isViewing() : Boolean
      {
         return _SafeStr_7287;
      }
      
      public function get isLoading() : Boolean
      {
         return _SafeStr_7942;
      }
      
      protected function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(param1);
         _SafeStr_2452.addMessageEvent(param1);
      }
      
      private function removeMessageEvents() : void
      {
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_2452.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_2472)
         {
            return;
         }
         removeMessageEvents();
         var _loc1_:_SafeCls_75 = this as _SafeCls_75;
         if(_loc1_ != null)
         {
            controller.context.removeUpdateReceiver(_loc1_);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2472;
      }
      
      public function permissionsUpdated() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6198 = "_-H2k"
 * @identifier _SafeStr_2452 = "_-D2J"
 * @identifier _SafeStr_2472 = "_-71o"
 * @identifier _SafeStr_7283 = "_-bY"
 * @identifier _SafeStr_7287 = "_-B1t"
 * @identifier _SafeStr_7942 = "_-R13"
 */
