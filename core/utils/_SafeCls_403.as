package com.sulake.core.utils
{
   import flash.text.Font;
   import flash.utils.getQualifiedClassName;
   
   public class _SafeCls_403
   {
      
      private static var _SafeStr_3593:Boolean = false;
      
      private static const _SafeStr_2735:_SafeCls_58 = new _SafeCls_58();
      
      private static const _SafeStr_2333:_SafeCls_58 = new _SafeCls_58();
      
      init();
      
      public function _SafeCls_403()
      {
         super();
      }
      
      public static function isSystemFont(param1:String) : Boolean
      {
         return _SafeStr_2735.getValue(param1) != null;
      }
      
      public static function isEmbeddedFont(param1:String) : Boolean
      {
         return _SafeStr_2333.getValue(param1) != null;
      }
      
      public static function get systemFonts() : _SafeCls_58
      {
         return _SafeStr_2735;
      }
      
      public static function get embeddedFonts() : _SafeCls_58
      {
         return _SafeStr_2333;
      }
      
      public static function registerFont(param1:Class) : Font
      {
         var _loc2_:Font = null;
         var _loc5_:* = 0;
         Font.registerFont(param1 as Class);
         var _loc3_:String = getQualifiedClassName(param1);
         var _loc6_:Array = Font.enumerateFonts(false);
         var _loc4_:int;
         _loc5_ = _loc4_ = int(_loc6_.length);
         while(_loc5_ > 0)
         {
            _loc2_ = _loc6_[_loc5_ - 1];
            if(getQualifiedClassName(_loc2_) == _loc3_)
            {
               break;
            }
            _loc5_--;
         }
         _SafeStr_2333.add(_loc2_.fontName,_loc2_);
         return _loc2_;
      }
      
      private static function init() : void
      {
         var _loc2_:Array = null;
         var _loc1_:Array = null;
         if(!_SafeStr_3593)
         {
            _loc2_ = Font.enumerateFonts(true);
            _loc1_ = Font.enumerateFonts(false);
            for each(var _loc3_ in _loc2_)
            {
               if(_loc1_.indexOf(_loc3_) == -1)
               {
                  _SafeStr_2735.add(_loc3_.fontName,_loc3_);
               }
            }
            _SafeStr_3593 = true;
         }
      }
      
      public static function refresh() : void
      {
         var _loc1_:Font = null;
         var _loc5_:Font = null;
         var _loc3_:int = 0;
         var _loc4_:Array = Font.enumerateFonts(false);
         var _loc2_:int = int(_loc4_.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = _loc4_[_loc3_];
            _loc5_ = _SafeStr_2333.getValue(_loc1_.fontName);
            if(!_loc5_ || _loc5_.fontType != _loc1_.fontType || _loc5_.fontStyle != _loc1_.fontStyle)
            {
               _SafeStr_2333.add(_loc1_.fontName,_loc1_);
            }
            _loc3_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_403 = "_-zm"
 * @identifier _SafeStr_2333 = "_-s5"
 * @identifier _SafeStr_2735 = "_-Le"
 * @identifier _SafeStr_3593 = "_-k1p"
 */
