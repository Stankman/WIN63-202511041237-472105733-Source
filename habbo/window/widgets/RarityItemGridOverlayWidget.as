package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.utils._SafeCls_6355;
   
   public class RarityItemGridOverlayWidget implements IRarityItemGridOverlayWidget
   {
      
      public static const TYPE:String = "rarity_item_overlay_grid";
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _SafeStr_3091:int;
      
      private var _SafeStr_10278:IStaticBitmapWrapperWindow;
      
      public function RarityItemGridOverlayWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _SafeCls_5986(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("rarity_item_overlay_griditem_xml").content)));
         _SafeStr_6691.rootWindow = _SafeStr_2622;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set rarityLevel(param1:int) : void
      {
         _SafeStr_3091 = param1;
         var _loc2_:_SafeCls_6139 = _SafeCls_6139(_SafeStr_2622.findChildByName("rarity_item_overlay_plaque_number_bitmap"));
         _loc2_.bitmap = _SafeCls_6355.createBitmap(_windowManager.assets,rarityLevel,_loc2_.width,_loc2_.height);
      }
      
      public function get rarityLevel() : int
      {
         return _SafeStr_3091;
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
            if(_SafeStr_6691 != null)
            {
               _SafeStr_6691.rootWindow = null;
               _SafeStr_6691 = null;
            }
            if(_SafeStr_2622 != null)
            {
               _SafeStr_2622.dispose();
               _SafeStr_2622 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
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
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6355 = "_-O21"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_3091 = "_-TG"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_10278 = "_-hh"
 */
