package com.sulake.core.window.utils
{
   import com.sulake.core.window._SafeCls_5959;
   
   public class WindowRectLimits implements IRectLimiter
   {
      
      private var _minWidth:int = -2147483648;
      
      private var _maxWidth:int = 2147483647;
      
      private var _SafeStr_6915:int = -2147483648;
      
      private var _SafeStr_6932:int = 2147483647;
      
      private var _SafeStr_2479:_SafeCls_5959;
      
      public function WindowRectLimits(param1:_SafeCls_5959)
      {
         super();
         _SafeStr_2479 = param1;
      }
      
      public function get minWidth() : int
      {
         return _minWidth;
      }
      
      public function get maxWidth() : int
      {
         return _maxWidth;
      }
      
      public function get minHeight() : int
      {
         return _SafeStr_6915;
      }
      
      public function get maxHeight() : int
      {
         return _SafeStr_6932;
      }
      
      public function set minWidth(param1:int) : void
      {
         _minWidth = param1;
         if(_minWidth > -2147483648 && !_SafeStr_2479.disposed && _SafeStr_2479.width < _minWidth)
         {
            _SafeStr_2479.width = _minWidth;
         }
      }
      
      public function set maxWidth(param1:int) : void
      {
         _maxWidth = param1;
         if(_maxWidth < 2147483647 && !_SafeStr_2479.disposed && _SafeStr_2479.width > _maxWidth)
         {
            _SafeStr_2479.width = _maxWidth;
         }
      }
      
      public function set minHeight(param1:int) : void
      {
         _SafeStr_6915 = param1;
         if(_SafeStr_6915 > -2147483648 && !_SafeStr_2479.disposed && _SafeStr_2479.height < _SafeStr_6915)
         {
            _SafeStr_2479.height = _SafeStr_6915;
         }
      }
      
      public function set maxHeight(param1:int) : void
      {
         _SafeStr_6932 = param1;
         if(_SafeStr_6932 < 2147483647 && !_SafeStr_2479.disposed && _SafeStr_2479.height > _SafeStr_6932)
         {
            _SafeStr_2479.height = _SafeStr_6932;
         }
      }
      
      public function get isEmpty() : Boolean
      {
         return _minWidth == -2147483648 && _maxWidth == 2147483647 && _SafeStr_6915 == -2147483648 && _SafeStr_6932 == 2147483647;
      }
      
      public function setEmpty() : void
      {
         _minWidth = -2147483648;
         _maxWidth = 2147483647;
         _SafeStr_6915 = -2147483648;
         _SafeStr_6932 = 2147483647;
      }
      
      public function limit() : void
      {
         if(!isEmpty && _SafeStr_2479)
         {
            if(_SafeStr_2479.width < _minWidth)
            {
               _SafeStr_2479.width = _minWidth;
            }
            else if(_SafeStr_2479.width > _maxWidth)
            {
               _SafeStr_2479.width = _maxWidth;
            }
            if(_SafeStr_2479.height < _SafeStr_6915)
            {
               _SafeStr_2479.height = _SafeStr_6915;
            }
            else if(_SafeStr_2479.height > _SafeStr_6932)
            {
               _SafeStr_2479.height = _SafeStr_6932;
            }
         }
      }
      
      public function assign(param1:int, param2:int, param3:int, param4:int) : void
      {
         _minWidth = param1;
         _maxWidth = param2;
         _SafeStr_6915 = param3;
         _SafeStr_6932 = param4;
         limit();
      }
      
      public function clone(param1:_SafeCls_5959) : WindowRectLimits
      {
         var _loc2_:WindowRectLimits = new WindowRectLimits(param1);
         _loc2_._minWidth = _minWidth;
         _loc2_._maxWidth = _maxWidth;
         _loc2_._SafeStr_6915 = _SafeStr_6915;
         _loc2_._SafeStr_6932 = _SafeStr_6932;
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeStr_2479 = "_-B17"
 * @identifier _SafeStr_6915 = "_-T"
 * @identifier _SafeStr_6932 = "_-C2v"
 */
