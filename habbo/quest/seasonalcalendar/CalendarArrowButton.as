package com.sulake.habbo.quest.seasonalcalendar
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class CalendarArrowButton
   {
      
      public static const DIRECTION_BACK:int = 0;
      
      public static const _SafeStr_10718:int = 1;
      
      public static const STATE_INACTIVE:int = 0;
      
      public static const STATE_ACTIVE:int = 1;
      
      public static const STATE_HILITE:int = 2;
      
      private static const PRESSED_OFFSET_PIXELS:Point = new Point(1,1);
      
      private var _window:_SafeCls_6139;
      
      private var _callback:Function;
      
      private var _SafeStr_2288:int = 0;
      
      private var _pressed:Boolean = false;
      
      private var _SafeStr_8711:Point;
      
      private var _SafeStr_8262:BitmapData;
      
      private var _SafeStr_8312:BitmapData;
      
      private var _SafeStr_8277:BitmapData;
      
      public function CalendarArrowButton(param1:_SafeCls_55, param2:_SafeCls_6139, param3:int, param4:Function)
      {
         super();
         _window = param2;
         _window.procedure = procedure;
         _callback = param4;
         switch(param3)
         {
            case 0:
               _SafeStr_8312 = BitmapData(param1.getAssetByName("arrow_back_active").content).clone();
               _SafeStr_8262 = BitmapData(param1.getAssetByName("arrow_back_inactive").content).clone();
               _SafeStr_8277 = BitmapData(param1.getAssetByName("arrow_back_hilite").content).clone();
               break;
            case 1:
               _SafeStr_8312 = BitmapData(param1.getAssetByName("arrow_next_active").content).clone();
               _SafeStr_8262 = BitmapData(param1.getAssetByName("arrow_next_inactive").content).clone();
               _SafeStr_8277 = BitmapData(param1.getAssetByName("arrow_next_hilite").content).clone();
         }
         _SafeStr_8711 = new Point(_window.x,_window.y);
         updateWindow();
      }
      
      public function dispose() : void
      {
         _SafeStr_8312 = null;
         _SafeStr_8277 = null;
         _SafeStr_8262 = null;
         _window.procedure = null;
         _window = null;
         _callback = null;
      }
      
      public function activate() : void
      {
         if(_SafeStr_2288 != 1 && _SafeStr_2288 != 2)
         {
            _SafeStr_2288 = 1;
         }
         updateWindow();
      }
      
      public function deactivate() : void
      {
         _SafeStr_2288 = 0;
         updateWindow();
      }
      
      public function isInactive() : Boolean
      {
         return _SafeStr_2288 == 0;
      }
      
      private function updateWindow() : void
      {
         switch(_SafeStr_2288)
         {
            case 0:
               _window.bitmap = _SafeStr_8262;
               break;
            case 1:
               _window.bitmap = _SafeStr_8312;
               break;
            case 2:
               _window.bitmap = _SafeStr_8277;
         }
         if(_pressed)
         {
            _window.x = _SafeStr_8711.x + PRESSED_OFFSET_PIXELS.x;
            _window.y = _SafeStr_8711.y + PRESSED_OFFSET_PIXELS.y;
         }
         else
         {
            _window.position = _SafeStr_8711;
         }
      }
      
      private function procedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1 as WindowMouseEvent != null)
         {
            switch(param1.type)
            {
               case "WME_OVER":
                  if(_SafeStr_2288 != 0)
                  {
                     _SafeStr_2288 = 2;
                  }
                  break;
               case "WME_OUT":
                  if(_SafeStr_2288 != 0)
                  {
                     _SafeStr_2288 = 1;
                  }
                  break;
               case "WME_DOWN":
                  _pressed = true;
                  break;
               case "WME_UP":
               case "WME_UP_OUTSIDE":
                  _pressed = false;
            }
            updateWindow();
            _callback(param1,param2);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2288 = "_-6c"
 * @identifier _SafeStr_8262 = "_-B2G"
 * @identifier _SafeStr_8277 = "_-p1i"
 * @identifier _SafeStr_8312 = "_-8R"
 * @identifier _SafeStr_8711 = "_-lO"
 * @identifier _SafeStr_10718 = "_-320"
 */
