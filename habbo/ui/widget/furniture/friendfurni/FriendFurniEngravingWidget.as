package com.sulake.habbo.ui.widget.furniture.friendfurni
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_6188;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class FriendFurniEngravingWidget extends RoomWidgetBase
   {
      
      private var _stuffId:int = -1;
      
      private var _SafeStr_7331:FriendFurniEngravingView;
      
      public function FriendFurniEngravingWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52)
      {
         super(param1,param2,param3,param4);
         engravingWidgetHandler.widget = this;
      }
      
      public function get stuffId() : int
      {
         return _stuffId;
      }
      
      public function get engravingWidgetHandler() : _SafeCls_6188
      {
         return _SafeStr_6562 as _SafeCls_6188;
      }
      
      public function open(param1:int, param2:int, param3:StringArrayStuffData) : void
      {
         close(_stuffId);
         _stuffId = param1;
         switch(param2)
         {
            case 0:
               _SafeStr_7331 = new LoveLockEngravingView(this,param3);
               break;
            case 3:
               _SafeStr_7331 = new WildWestEngravingView(this,param3);
               break;
            case 4:
               _SafeStr_7331 = new HabboweenEngravingView(this,param3);
         }
         _SafeStr_7331.open();
      }
      
      public function close(param1:int) : void
      {
         if(param1 == _stuffId && _SafeStr_7331)
         {
            _SafeStr_7331.dispose();
            _SafeStr_7331 = null;
            _stuffId = -1;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_6188 = "_-RW"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_7331 = "_-j1f"
 */
