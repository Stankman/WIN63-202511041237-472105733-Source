package com.sulake.habbo.window.widgets
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class SeparatorWidget implements ISeparatorWidget
   {
      
      public static const TYPE:String = "separator";
      
      private static const VERTICAL_KEY:String = "separator:vertical";
      
      private static const BORDER_IMAGE_HORIZONTAL:String = "illumina_light_separator_horizontal";
      
      private static const BORDER_IMAGE_VERTICAL:String = "illumina_light_separator_vertical";
      
      private static const VERTICAL_DEFAULT:PropertyStruct = new PropertyStruct("separator:vertical",false,"Boolean");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _SafeStr_6617:_SafeCls_6139;
      
      private var _SafeStr_6784:BitmapData;
      
      private var _children:_SafeCls_5986;
      
      private var _SafeStr_7806:Boolean = Boolean(VERTICAL_DEFAULT.value);
      
      public function SeparatorWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("separator_xml").content as XML) as _SafeCls_5986;
         _SafeStr_6617 = _SafeStr_2622.getChildByName("canvas") as _SafeCls_6139;
         _children = _SafeStr_2622.getChildByName("children") as _SafeCls_5986;
         _SafeStr_6617.addEventListener("WE_RESIZE",onChange);
         _SafeStr_6617.addEventListener("WE_RESIZED",onChange);
         _children.addEventListener("WE_CHILD_ADDED",onChange);
         _children.addEventListener("WE_CHILD_REMOVED",onChange);
         _children.addEventListener("WE_CHILD_RELOCATED",onChange);
         _children.addEventListener("WE_CHILD_RESIZED",onChange);
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
      }
      
      private function onChange(param1:_SafeCls_5966) : void
      {
         refresh();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6784 != null)
            {
               _SafeStr_6784.dispose();
               _SafeStr_6784 = null;
            }
            if(_SafeStr_6617 != null)
            {
               _SafeStr_6617.removeEventListener("WE_RESIZE",onChange);
               _SafeStr_6617.removeEventListener("WE_RESIZED",onChange);
               _SafeStr_6617 = null;
            }
            if(_children != null)
            {
               _children.removeEventListener("WE_CHILD_ADDED",onChange);
               _children.removeEventListener("WE_CHILD_REMOVED",onChange);
               _children.removeEventListener("WE_CHILD_RELOCATED",onChange);
               _children.removeEventListener("WE_CHILD_RESIZED",onChange);
               _children = null;
            }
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
         return _children.iterator;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(VERTICAL_DEFAULT.withValue(_SafeStr_7806));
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
            var _loc3_:* = _loc2_.key;
            if("separator:vertical" === _loc3_)
            {
               vertical = Boolean(_loc2_.value);
            }
         }
      }
      
      public function get vertical() : Boolean
      {
         return _SafeStr_7806;
      }
      
      public function set vertical(param1:Boolean) : void
      {
         _SafeStr_7806 = param1;
         refresh();
      }
      
      private function refresh() : void
      {
         var _loc1_:BitmapData = null;
         var _loc4_:Point = null;
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_6784 == null || _SafeStr_6784.width != _SafeStr_6617.width || _SafeStr_6784.height != _SafeStr_6617.height)
         {
            if(_SafeStr_6784 != null)
            {
               _SafeStr_6784.dispose();
            }
            _SafeStr_6784 = new BitmapData(Math.max(1,_SafeStr_6617.width),Math.max(1,_SafeStr_6617.height),true,0);
            _SafeStr_6617.bitmap = _SafeStr_6784;
         }
         _SafeStr_6784.lock();
         _SafeStr_6784.fillRect(new Rectangle(0,0,_SafeStr_6617.width,_SafeStr_6617.height),0);
         var _loc3_:BitmapDataAsset = _windowManager.assets.getAssetByName(_SafeStr_7806 ? "illumina_light_separator_vertical" : "illumina_light_separator_horizontal") as BitmapDataAsset;
         if(_loc3_ != null)
         {
            _loc1_ = _loc3_.content as BitmapData;
            if(_SafeStr_7806)
            {
               _loc4_ = new Point(_SafeStr_6617.width / 2 - 1,0);
               while(_loc4_.y < _SafeStr_6617.height)
               {
                  _SafeStr_6784.copyPixels(_loc1_,_loc3_.rectangle,_loc4_);
                  _loc4_.y += _loc3_.rectangle.height;
               }
            }
            else
            {
               _loc4_ = new Point(0,_SafeStr_6617.height / 2 - 1);
               while(_loc4_.x < _SafeStr_6617.width)
               {
                  _SafeStr_6784.copyPixels(_loc1_,_loc3_.rectangle,_loc4_);
                  _loc4_.x += _loc3_.rectangle.width;
               }
            }
         }
         for each(var _loc2_ in _children.iterator)
         {
            if(_loc2_.visible)
            {
               _SafeStr_6784.fillRect(_loc2_.rectangle,0);
            }
         }
         _SafeStr_6784.unlock();
         _SafeStr_6617.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_6617 = "_-1R"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_6784 = "_-D2j"
 * @identifier _SafeStr_7806 = "_-n1l"
 */
