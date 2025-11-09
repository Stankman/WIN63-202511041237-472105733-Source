package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils._SafeCls_6125;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.enum.ProgressIndicatorMode;
   import com.sulake.habbo.window.enum.ProgressIndicatorStyle;
   import flash.display.BitmapData;
   
   public class ProgressIndicatorWidget implements _SafeCls_6152
   {
      
      public static const TYPE:String = "progress_indicator";
      
      private static const STYLE_KEY:String = "progress_indicator:style";
      
      private static const SIZE_KEY:String = "progress_indicator:size";
      
      private static const _SafeStr_10805:String = "progress_indicator:position";
      
      private static const MODE_KEY:String = "progress_indicator:mode";
      
      private static const MAXIMUM_SIZE:uint = 1000;
      
      private static const STYLE_DEFAULT:PropertyStruct = new PropertyStruct("progress_indicator:style","flat","String",false,ProgressIndicatorStyle.ALL);
      
      private static const SIZE_DEFAULT:PropertyStruct = new PropertyStruct("progress_indicator:size",1,"uint");
      
      private static const POSITION_DEFAULT:PropertyStruct = new PropertyStruct("progress_indicator:position",0,"uint");
      
      private static const MODE_DEFAULT:PropertyStruct = new PropertyStruct("progress_indicator:mode","position","String",false,ProgressIndicatorMode.ALL);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:IItemListWindow;
      
      private var _SafeStr_2942:uint = uint(POSITION_DEFAULT.value);
      
      private var _style:String = String(STYLE_DEFAULT.value);
      
      private var _SafeStr_3705:String = String(MODE_DEFAULT.value);
      
      public function ProgressIndicatorWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("progress_indicator_xml").content as XML) as IItemListWindow;
         _SafeStr_6691.setParamFlag(147456);
         _SafeStr_6691.rootWindow = _SafeStr_2622;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_2622 != null)
            {
               _SafeStr_2622.dispose();
               _SafeStr_2622 = null;
            }
            if(_SafeStr_6691 != null)
            {
               _SafeStr_6691.rootWindow = null;
               _SafeStr_6691 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(STYLE_DEFAULT.withValue(_style));
         _loc1_.push(SIZE_DEFAULT.withValue(size));
         _loc1_.push(POSITION_DEFAULT.withValue(_SafeStr_2942));
         _loc1_.push(MODE_DEFAULT.withValue(_SafeStr_3705));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "progress_indicator:style":
                  style = String(_loc2_.value);
                  break;
               case "progress_indicator:size":
                  size = uint(_loc2_.value);
                  break;
               case "progress_indicator:position":
                  position = uint(_loc2_.value);
                  break;
               case "progress_indicator:mode":
                  mode = String(_loc2_.value);
            }
         }
      }
      
      public function get style() : String
      {
         return _style;
      }
      
      public function set style(param1:String) : void
      {
         _style = param1;
         refresh();
      }
      
      public function get size() : uint
      {
         return _SafeStr_2622.numListItems;
      }
      
      public function set size(param1:uint) : void
      {
         param1 = Math.min(Math.max(param1,1),1000);
         if(param1 != size)
         {
            while(param1 < size)
            {
               _SafeStr_2622.removeListItemAt(size - 1);
            }
            while(param1 > size)
            {
               _SafeStr_2622.addListItem(_SafeStr_2622.getListItemAt(0).clone());
            }
            refresh();
         }
      }
      
      public function get position() : uint
      {
         return _SafeStr_2942;
      }
      
      public function set position(param1:uint) : void
      {
         _SafeStr_2942 = param1;
         refresh();
      }
      
      public function get mode() : String
      {
         return _SafeStr_3705;
      }
      
      public function set mode(param1:String) : void
      {
         _SafeStr_3705 = param1;
         refresh();
      }
      
      private function refresh() : void
      {
         var _loc3_:int = 0;
         var _loc4_:IStaticBitmapWrapperWindow = null;
         var _loc2_:* = false;
         var _loc1_:BitmapData = null;
         _loc3_ = 0;
         while(_loc3_ < size)
         {
            _loc4_ = _SafeStr_2622.getListItemAt(_loc3_) as IStaticBitmapWrapperWindow;
            switch(_SafeStr_3705)
            {
               case "position":
                  _loc2_ = _loc3_ + 1 == position;
                  break;
               case "progress":
                  _loc2_ = _loc3_ < position;
            }
            _loc4_.assetUri = "progress_disk_" + _style + (_loc2_ ? "_on" : "_off");
            _loc1_ = _SafeCls_6125(_loc4_).bitmapData;
            _loc4_.width = _loc1_.width;
            _loc4_.height = _loc1_.height;
            _SafeStr_2622.height = _loc1_.height;
            _loc3_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6125 = "_-O1n"
 * @identifier _SafeCls_6152 = "_-r18"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_2942 = "_-oX"
 * @identifier _SafeStr_3705 = "_-T2"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_10805 = "_-11c"
 */
