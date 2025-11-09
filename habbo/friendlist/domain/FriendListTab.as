package com.sulake.habbo.friendlist.domain
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.friendlist.HabboFriendList;
   import com.sulake.habbo.friendlist.ITabView;
   
   public class FriendListTab
   {
      
      private var _SafeStr_2485:int;
      
      private var _name:String;
      
      private var _footerName:String;
      
      private var _headerPicName:String;
      
      private var _SafeStr_9366:ITabView;
      
      private var _SafeStr_8214:Boolean;
      
      private var _selected:Boolean;
      
      private var _SafeStr_6543:_SafeCls_5986;
      
      public function FriendListTab(param1:HabboFriendList, param2:int, param3:ITabView, param4:String, param5:String, param6:String)
      {
         super();
         _SafeStr_2485 = param2;
         _name = param4;
         _SafeStr_9366 = param3;
         _footerName = param5;
         _headerPicName = param6;
         _SafeStr_9366.init(param1);
      }
      
      public function setSelected(param1:Boolean) : void
      {
         if(param1)
         {
            _SafeStr_8214 = false;
         }
         _selected = param1;
      }
      
      public function setNewMessageArrived(param1:Boolean) : void
      {
         if(selected)
         {
            _SafeStr_8214 = false;
         }
         else
         {
            _SafeStr_8214 = param1;
         }
      }
      
      public function get newMessageArrived() : Boolean
      {
         return _SafeStr_8214;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get footerName() : String
      {
         return _footerName;
      }
      
      public function get headerPicName() : String
      {
         return _headerPicName;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function get tabView() : ITabView
      {
         return _SafeStr_9366;
      }
      
      public function get view() : _SafeCls_5986
      {
         return _SafeStr_6543;
      }
      
      public function set view(param1:_SafeCls_5986) : void
      {
         _SafeStr_6543 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_6543 = "_-B2W"
 * @identifier _SafeStr_8214 = "_-RT"
 * @identifier _SafeStr_9366 = "_-u1g"
 */
