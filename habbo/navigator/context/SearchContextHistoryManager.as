package com.sulake.habbo.navigator.context
{
   import com.sulake.habbo.navigator.HabboNewNavigator;
   
   public class SearchContextHistoryManager
   {
      
      private var _SafeStr_7054:Vector.<SearchContext> = new Vector.<SearchContext>(0);
      
      private var _browsingOffset:int = -1;
      
      public function SearchContextHistoryManager(param1:HabboNewNavigator)
      {
         super();
      }
      
      public function addSearchContextAtCurrentOffset(param1:SearchContext) : int
      {
         if(_SafeStr_7054.length > _browsingOffset + 1)
         {
            _SafeStr_7054.splice(_browsingOffset + 1,_SafeStr_7054.length - _browsingOffset);
         }
         _SafeStr_7054.push(param1);
         return ++_browsingOffset;
      }
      
      public function getPreviousSearchContextAndGoBack() : SearchContext
      {
         if(hasPrevious)
         {
            return _SafeStr_7054[--_browsingOffset];
         }
         return null;
      }
      
      public function getNextSearchContextAndMoveForward() : SearchContext
      {
         if(hasNext)
         {
            return _SafeStr_7054[++_browsingOffset];
         }
         return null;
      }
      
      public function get hasNext() : Boolean
      {
         return _browsingOffset + 1 < _SafeStr_7054.length;
      }
      
      public function get hasPrevious() : Boolean
      {
         return _browsingOffset > 0 && _SafeStr_7054.length > 0;
      }
      
      public function toString() : String
      {
         var _loc1_:int = 0;
         var _loc2_:String = "history: [";
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_7054.length)
         {
            _loc2_ += _SafeStr_7054[_loc1_].toString();
            if(_loc1_ < _SafeStr_7054.length - 1)
            {
               _loc2_ = _loc2_ += ",";
            }
            _loc1_++;
         }
         return _loc2_ + "] browsing offset: " + _browsingOffset;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7054 = "_-r16"
 */
