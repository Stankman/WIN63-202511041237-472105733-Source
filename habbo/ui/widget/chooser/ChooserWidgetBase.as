package com.sulake.habbo.ui.widget.chooser
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRoomObjectMessage;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class ChooserWidgetBase extends RoomWidgetBase
   {
      
      public function ChooserWidgetBase(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55 = null, param4:_SafeCls_52 = null)
      {
         super(param1,param2,param3,param4);
      }
      
      public function choose(param1:int, param2:int) : void
      {
         var _loc3_:RoomWidgetRoomObjectMessage = new RoomWidgetRoomObjectMessage("RWROM_SELECT_OBJECT",param1,param2);
         messageListener.processWidgetMessage(_loc3_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 */
