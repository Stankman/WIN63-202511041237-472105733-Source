package com.sulake.habbo.navigator.roomsettings
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator._SafeCls_4297;
   
   public class BanListCtrl extends UserListCtrl
   {
      
      private var _SafeStr_6808:int = -1;
      
      public function BanListCtrl(param1:_SafeCls_4297)
      {
         super(param1,false);
      }
      
      override protected function getRowView() : _SafeCls_5986
      {
         return _SafeCls_5986(_navigator.getXmlWindow("ros_banned_user"));
      }
      
      override protected function onBgMouseClick(param1:_SafeCls_5966) : void
      {
         _SafeStr_6808 = param1.target.parent.id;
         refreshColorsAfterClick(param1.target.findParentByName("moderation_banned_users") as IItemListWindow);
      }
      
      override protected function getBgColor(param1:int, param2:Boolean) : uint
      {
         if(param1 == _SafeStr_6808)
         {
            return 4288329945;
         }
         return super.getBgColor(param1,param2);
      }
      
      private function refreshColorsAfterClick(param1:IItemListWindow) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_5986 = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_2494)
         {
            _loc2_ = _SafeCls_5986(param1.getListItemAt(_loc3_));
            _loc2_.color = this.getBgColor(_loc3_,false);
            _loc3_++;
         }
      }
      
      public function get selectedRow() : int
      {
         return _SafeStr_6808;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2494 = "_-92E"
 * @identifier _SafeStr_6808 = "_-Ax"
 */
