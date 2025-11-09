package com.sulake.habbo.communication.messages.incoming.userdefinedroomevents.wiredcontext
{
   import _SafePkg_2089.AllVariablesInRoom;
   import _SafePkg_2089.SharedGlobalPlaceholderList;
   import _SafePkg_2089.SharedVariableList;
   import _SafePkg_2089.VariableInfoAndHolders;
   import _SafePkg_2089.VariableInfoAndValue;
   import _SafePkg_2089.VariableList;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class WiredContext
   {
      
      public static var EMPTY:WiredContext = new WiredContext(null);
      
      private var _SafeStr_3205:AllVariablesInRoom = null;
      
      private var _SafeStr_3375:VariableInfoAndHolders = null;
      
      private var _SafeStr_2983:VariableInfoAndHolders = null;
      
      private var _SafeStr_3709:VariableInfoAndValue = null;
      
      private var _SafeStr_3660:VariableList = null;
      
      private var _SafeStr_2941:SharedVariableList = null;
      
      private var _SafeStr_3686:SharedGlobalPlaceholderList = null;
      
      public function WiredContext(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super();
         if(param1 == null)
         {
            return;
         }
         var _loc4_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            _loc2_ = param1.readInteger();
            switch(_loc2_)
            {
               case _SafeCls_2123._SafeStr_3837:
                  _SafeStr_3205 = new AllVariablesInRoom(param1);
                  break;
               case _SafeCls_2123._SafeStr_3823:
                  _SafeStr_3375 = new VariableInfoAndHolders(param1);
                  break;
               case _SafeCls_2123._SafeStr_3839:
                  _SafeStr_2983 = new VariableInfoAndHolders(param1);
                  break;
               case _SafeCls_2123._SafeStr_3819:
                  _SafeStr_3709 = new VariableInfoAndValue(param1);
                  break;
               case _SafeCls_2123._SafeStr_3836:
                  _SafeStr_2941 = new SharedVariableList(param1);
                  break;
               case _SafeCls_2123._SafeStr_3833:
                  _SafeStr_3660 = VariableList.createFromMessage(param1);
                  break;
               case _SafeCls_2123._SafeStr_3828:
                  _SafeStr_3686 = new SharedGlobalPlaceholderList(param1);
            }
            _loc3_++;
         }
      }
      
      public function get roomVariablesList() : AllVariablesInRoom
      {
         return _SafeStr_3205;
      }
      
      public function get furniVariableInfo() : VariableInfoAndHolders
      {
         return _SafeStr_3375;
      }
      
      public function get userVariableInfo() : VariableInfoAndHolders
      {
         return _SafeStr_2983;
      }
      
      public function get globalVariableInfo() : VariableInfoAndValue
      {
         return _SafeStr_3709;
      }
      
      public function get referenceVariablesList() : SharedVariableList
      {
         return _SafeStr_2941;
      }
      
      public function get referencePlaceholderList() : SharedGlobalPlaceholderList
      {
         return _SafeStr_3686;
      }
      
      public function get rulesetVariables() : VariableList
      {
         return _SafeStr_3660;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2123 = "_-02A"
 * @identifier _SafePkg_2089 = "_-I1c"
 * @identifier _SafeStr_2941 = "_-62L"
 * @identifier _SafeStr_2983 = "_-IY"
 * @identifier _SafeStr_3205 = "_-eb"
 * @identifier _SafeStr_3375 = "_-ij"
 * @identifier _SafeStr_3660 = "_-dB"
 * @identifier _SafeStr_3686 = "_-618"
 * @identifier _SafeStr_3709 = "_-eZ"
 * @identifier _SafeStr_3819 = "_-F2J"
 * @identifier _SafeStr_3823 = "_-61P"
 * @identifier _SafeStr_3828 = "_-12w"
 * @identifier _SafeStr_3833 = "_-I2G"
 * @identifier _SafeStr_3836 = "_-B24"
 * @identifier _SafeStr_3837 = "_-yS"
 * @identifier _SafeStr_3839 = "_-G2s"
 */
