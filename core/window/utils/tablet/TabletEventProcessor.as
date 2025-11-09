package com.sulake.core.window.utils.tablet
{
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window.utils.EventProcessorState;
   import com.sulake.core.window.utils.IEventQueue;
   import com.sulake.core.window.utils.MouseEventProcessor;
   
   public class TabletEventProcessor extends MouseEventProcessor
   {
      
      private var _SafeStr_10408:String = "";
      
      public function TabletEventProcessor()
      {
         super();
      }
      
      override public function process(param1:EventProcessorState, param2:IEventQueue) : void
      {
         if(param2.length == 0)
         {
            return;
         }
         _SafeStr_6667 = param1.desktop;
         _SafeStr_6654 = param1._SafeStr_8752 as WindowController;
         _SafeStr_6695 = param1.lastClickTarget as WindowController;
         _SafeStr_6770 = param1.renderer;
         _eventTrackers = param1.eventTrackers;
         param2.begin();
         param2.end();
         param1.desktop = _SafeStr_6667;
         param1._SafeStr_8752 = _SafeStr_6654;
         param1.lastClickTarget = _SafeStr_6695;
         param1.renderer = _SafeStr_6770;
         param1.eventTrackers = _eventTrackers;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6654 = "_-yY"
 * @identifier _SafeStr_6667 = "_-K2a"
 * @identifier _SafeStr_6695 = "_-F1B"
 * @identifier _SafeStr_6770 = "_-z1U"
 * @identifier _SafeStr_8752 = "_-M2N"
 * @identifier _SafeStr_10408 = "_-G1X"
 */
