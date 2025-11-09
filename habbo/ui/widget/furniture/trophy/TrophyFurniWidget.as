package com.sulake.habbo.ui.widget.furniture.trophy
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.runtime._SafeCls_53;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetTrophyDataUpdateEvent;
   import com.sulake.habbo.window._SafeCls_4295;
   import flash.events.IEventDispatcher;
   
   public class TrophyFurniWidget extends RoomWidgetBase implements ITrophyFurniWidget
   {
      
      public static const VIEW_NIKO_SILVER:int = 10;
      
      public static const VIEW_NIKO_GOLD:int = 20;
      
      private var _name:String;
      
      private var _SafeStr_2294:String;
      
      private var _SafeStr_2512:String;
      
      private var _color:int;
      
      private var _SafeStr_2343:_SafeCls_53;
      
      private var _SafeStr_6543:ITrophyView;
      
      private var _SafeStr_9144:int;
      
      public function TrophyFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52, param5:_SafeCls_53)
      {
         super(param1,param2,param3,param4);
         _SafeStr_2343 = param5;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get date() : String
      {
         return _SafeStr_2294;
      }
      
      public function get message() : String
      {
         return _SafeStr_2512;
      }
      
      public function get color() : int
      {
         return _color;
      }
      
      public function get configuration() : _SafeCls_53
      {
         return _SafeStr_2343;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_6543)
         {
            _SafeStr_6543.dispose();
            _SafeStr_6543 = null;
         }
         _SafeStr_2343 = null;
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWTDUE_TROPHY_DATA",onObjectUpdate);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWTDUE_TROPHY_DATA",onObjectUpdate);
      }
      
      private function onObjectUpdate(param1:RoomWidgetTrophyDataUpdateEvent) : void
      {
         _name = param1.name;
         _SafeStr_2294 = param1.date;
         _SafeStr_2512 = param1.message;
         _color = param1.color - 1;
         _SafeStr_9144 = param1.viewType;
         if(_color < 0 || _color > 2)
         {
            _color = 0;
         }
         updateInterface();
      }
      
      private function updateInterface() : void
      {
         if(_SafeStr_6543 != null)
         {
            _SafeStr_6543.dispose();
         }
         switch(_SafeStr_9144 - 10)
         {
            case 0:
            case 10:
               _SafeStr_6543 = new NikoTrophyView(this,_SafeStr_9144);
               break;
            default:
               _SafeStr_6543 = new TrophyView(this);
         }
         _SafeStr_6543.showInterface();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_53 = "_-pa"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeStr_2294 = "_-R0"
 * @identifier _SafeStr_2343 = "_-Z18"
 * @identifier _SafeStr_2512 = "_-zR"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_9144 = "_-xX"
 */
