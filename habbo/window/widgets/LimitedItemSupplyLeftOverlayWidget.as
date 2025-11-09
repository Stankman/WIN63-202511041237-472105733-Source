package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class LimitedItemSupplyLeftOverlayWidget implements ILimitedItemSupplyLeftOverlayWidget
   {
      
      public static const TYPE:String = "limited_item_overlay_supply";
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _SafeStr_9717:int;
      
      private var _SafeStr_9434:int;
      
      public function LimitedItemSupplyLeftOverlayWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _SafeCls_5986(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("unique_item_overlay_supply_xml").content)));
         _SafeStr_6691.rootWindow = _SafeStr_2622;
      }
      
      public function set supplyLeft(param1:int) : void
      {
         _SafeStr_9717 = param1;
         var _loc3_:ITextWindow = _SafeStr_2622.findChildByName("items_left_count") as ITextWindow;
         _loc3_.text = param1.toString();
         var _loc2_:Boolean = false;
         _SafeStr_2622.findChildByName("unique_item_sold_out_bitmap").visible = _loc2_;
      }
      
      public function get supplyLeft() : int
      {
         return _SafeStr_9717;
      }
      
      public function set serialNumber(param1:int) : void
      {
      }
      
      public function set seriesSize(param1:int) : void
      {
         _SafeStr_9434 = param1;
         var _loc2_:ITextWindow = _SafeStr_2622.findChildByName("items_total_count") as ITextWindow;
         _loc2_.text = param1.toString();
      }
      
      public function get serialNumber() : int
      {
         return 0;
      }
      
      public function get seriesSize() : int
      {
         return _SafeStr_9434;
      }
      
      public function get properties() : Array
      {
         return [];
      }
      
      public function set properties(param1:Array) : void
      {
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_2622 != null)
            {
               _SafeStr_2622.dispose();
               _SafeStr_2622 = null;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_2622 == null;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_9434 = "_-2n"
 * @identifier _SafeStr_9717 = "_-D2k"
 */
