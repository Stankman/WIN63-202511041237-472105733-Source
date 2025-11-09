package com.sulake.habbo.groups
{
   import _SafePkg_162._SafeCls_1466;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class DetailsWindowCtrl implements _SafeCls_47
   {
      
      private var _SafeStr_2590:HabboGroupsManager;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_8118:GroupDetailsCtrl;
      
      private var _groupId:int;
      
      public function DetailsWindowCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_2590 = param1;
         _SafeStr_8118 = new GroupDetailsCtrl(param1,true);
      }
      
      public function dispose() : void
      {
         _SafeStr_2590 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_8118)
         {
            _SafeStr_8118.dispose();
            _SafeStr_8118 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2590 == null;
      }
      
      public function isDisplayingGroup(param1:int) : Boolean
      {
         return _window != null && Boolean(_window.visible) && param1 == _groupId;
      }
      
      public function onGroupDetails(param1:_SafeCls_1466) : void
      {
         if(_window != null && Boolean(_window.visible) && param1.groupId == _groupId || param1.openDetails)
         {
            _groupId = param1.groupId;
            prepareWindow();
            _SafeStr_8118.onGroupDetails(_SafeCls_5986(_window.findChildByName("group_cont")),param1);
            if(param1.openDetails)
            {
               _window.visible = true;
               _window.activate();
            }
         }
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_6138(_SafeStr_2590.getXmlWindow("group_info_window"));
         _window.findChildByTag("close").procedure = onClose;
         _window.center();
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         close();
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _groupId = 0;
            _window.visible = false;
         }
      }
      
      public function onGroupDeactivated(param1:int) : void
      {
         if(_groupId == param1)
         {
            close();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_1466 = "_-z1X"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_8118 = "_-R1s"
 */
