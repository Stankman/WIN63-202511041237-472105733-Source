package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.utils._SafeCls_569;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.enum._SafeCls_6462;
   import flash.geom.Rectangle;
   
   public class BalloonWidget implements _SafeCls_6216
   {
      
      public static const TYPE:String = "balloon";
      
      private static const ARROW_PIVOT_KEY:String = "balloon:arrow_pivot";
      
      private static const ARROW_DISPLACEMENT_KEY:String = "balloon:arrow_displacement";
      
      private static const ARROW_ASSET_PREFIX:String = "illumina_light_balloon_arrow_";
      
      private static const ARROW_FREE_PADDING:int = 6;
      
      private static const ARROW_LENGTH:int = 6;
      
      private static const ARROW_WIDTH:int = 9;
      
      private static const ARROW_PIVOT_DEFAULT:PropertyStruct = new PropertyStruct("balloon:arrow_pivot","up, center","String",false,_SafeCls_6462.ALL);
      
      private static const ARROW_DISPLACEMENT_DEFAULT:PropertyStruct = new PropertyStruct("balloon:arrow_displacement",0,"int");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_9029:Boolean = false;
      
      private var _SafeStr_7045:Boolean = false;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _SafeStr_6658:_SafeCls_5986;
      
      private var _SafeStr_8251:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_7740:String = String(ARROW_PIVOT_DEFAULT.value);
      
      private var _SafeStr_7938:int = int(ARROW_DISPLACEMENT_DEFAULT.value);
      
      public function BalloonWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("balloon_xml").content as XML) as _SafeCls_5986;
         _SafeStr_8251 = _SafeStr_2622.findChildByName("bitmap") as IStaticBitmapWrapperWindow;
         _SafeStr_6658 = _SafeStr_2622.findChildByName("border") as _SafeCls_5986;
         syncFlags();
         _SafeStr_6691.addEventListener("WE_RESIZE",onChange);
         _SafeStr_6691.addEventListener("WE_RESIZED",onChange);
         _SafeStr_6658.addEventListener("WE_RESIZE",onChange);
         _SafeStr_6658.addEventListener("WE_RESIZED",onChange);
         _SafeStr_6691.rootWindow = _SafeStr_2622;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _SafeStr_2622.height = _SafeStr_6691.height;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6658 != null)
            {
               _SafeStr_6658.removeEventListener("WE_RESIZE",onChange);
               _SafeStr_6658.removeEventListener("WE_RESIZED",onChange);
               _SafeStr_6658 = null;
            }
            _SafeStr_8251 = null;
            if(_SafeStr_2622 != null)
            {
               _SafeStr_2622.dispose();
               _SafeStr_2622 = null;
            }
            if(_SafeStr_6691 != null)
            {
               _SafeStr_6691.removeEventListener("WE_RESIZE",onChange);
               _SafeStr_6691.removeEventListener("WE_RESIZED",onChange);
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
         return _SafeStr_6658?.iterator;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(ARROW_PIVOT_DEFAULT.withValue(_SafeStr_7740));
         _loc1_.push(ARROW_DISPLACEMENT_DEFAULT.withValue(_SafeStr_7938));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         _SafeStr_9029 = true;
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "balloon:arrow_pivot":
                  arrowPivot = String(_loc2_.value);
                  break;
               case "balloon:arrow_displacement":
                  arrowDisplacement = int(_loc2_.value);
            }
         }
         _SafeStr_9029 = false;
         refresh();
      }
      
      public function get arrowPivot() : String
      {
         return _SafeStr_7740;
      }
      
      public function set arrowPivot(param1:String) : void
      {
         _SafeStr_7740 = param1;
         clearFlags();
         refresh();
         syncFlags();
         refresh();
      }
      
      public function get arrowDisplacement() : int
      {
         return _SafeStr_7938;
      }
      
      public function set arrowDisplacement(param1:int) : void
      {
         _SafeStr_7938 = param1;
         refresh();
      }
      
      private function onChange(param1:_SafeCls_5966) : void
      {
         refresh();
      }
      
      private function syncFlags() : void
      {
         if(_SafeStr_6658 != null)
         {
            _SafeStr_6658.setParamFlag(131072,_SafeStr_6691.getParamFlag(131072));
            _SafeStr_6658.setParamFlag(147456,_SafeStr_6691.getParamFlag(147456));
         }
      }
      
      private function clearFlags() : void
      {
         if(_SafeStr_6658 != null)
         {
            _SafeStr_6658.setParamFlag(131072,false);
            _SafeStr_6658.setParamFlag(147456,false);
         }
      }
      
      private function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         if(_SafeStr_9029 || _SafeStr_7045 || _disposed || _SafeStr_6658 == null)
         {
            return;
         }
         var _loc4_:String;
         switch(_loc4_ = _SafeCls_6462.directionFromPivot(_SafeStr_7740))
         {
            case "up":
            case "down":
               _loc1_ = int(_SafeStr_6658.width);
               _loc3_ = _SafeStr_6658.height + 6 - 1;
               break;
            case "left":
            case "right":
               _loc1_ = _SafeStr_6658.width + 6 - 1;
               _loc3_ = int(_SafeStr_6658.height);
         }
         _SafeStr_7045 = true;
         if(_SafeStr_6691.testParamFlag(147456))
         {
            _SafeStr_2622.width = _loc1_;
            _SafeStr_2622.height = _loc3_;
         }
         else if(_SafeStr_6691.testParamFlag(131072))
         {
            _SafeStr_2622.width = Math.max(_SafeStr_6691.width,_loc1_);
            _SafeStr_2622.height = Math.max(_SafeStr_6691.height,_loc3_);
         }
         else
         {
            _SafeStr_2622.width = _SafeStr_6691.width;
            _SafeStr_2622.height = _SafeStr_6691.height;
         }
         _SafeStr_6691.width = _SafeStr_2622.width;
         _SafeStr_6691.height = _SafeStr_2622.height;
         _SafeStr_7045 = false;
         _SafeStr_8251.assetUri = "illumina_light_balloon_arrow_" + _loc4_;
         switch(_loc4_)
         {
            case "up":
            case "down":
               switch(_SafeCls_6462.positionFromPivot(_SafeStr_7740))
               {
                  case "minimum":
                     var _loc2_:int = 6;
                     break;
                  case "middle":
                     _loc2_ = (_SafeStr_2622.width - 9) / 2;
                     break;
                  case "maximum":
                     _loc2_ = _SafeStr_2622.width - 6 - 9;
               }
               _SafeStr_7045 = true;
               _SafeStr_6658.rectangle = new Rectangle(0,_loc4_ == "up" ? 6 - 1 : 0,_SafeStr_2622.width,_SafeStr_2622.height + 1 - 6);
               _SafeStr_7045 = false;
               _SafeStr_8251.rectangle = new Rectangle(_SafeCls_569.clamp(0 + _SafeStr_7938,6,_SafeStr_2622.width - 6),_loc4_ == "up" ? 0 : _SafeStr_6658.bottom - 1,9,6);
               break;
            case "left":
            case "right":
               switch(_SafeCls_6462.positionFromPivot(_SafeStr_7740))
               {
                  case "minimum":
                     _loc2_ = 6;
                     break;
                  case "middle":
                     _loc2_ = (_SafeStr_2622.height - 9) / 2;
                     break;
                  case "maximum":
                     _loc2_ = _SafeStr_2622.height - 6 - 9;
               }
               _SafeStr_7045 = true;
               _SafeStr_6658.rectangle = new Rectangle(_loc4_ == "left" ? 6 - 1 : 0,0,_SafeStr_2622.width + 1 - 6,_SafeStr_2622.height);
               _SafeStr_7045 = false;
               _SafeStr_8251.rectangle = new Rectangle(_loc4_ == "left" ? 0 : _SafeStr_6658.right - 1,_SafeCls_569.clamp(0 + _SafeStr_7938,6,_SafeStr_2622.height - 6),6,9);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_569 = "_-H1k"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6216 = "_-J1B"
 * @identifier _SafeCls_6462 = "_-Kz"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_6658 = "_-LJ"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_7045 = "_-z19"
 * @identifier _SafeStr_7740 = "_-or"
 * @identifier _SafeStr_7938 = "_-91R"
 * @identifier _SafeStr_8251 = "_-r12"
 * @identifier _SafeStr_9029 = "_-i1e"
 */
