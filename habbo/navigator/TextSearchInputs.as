package com.sulake.habbo.navigator
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class TextSearchInputs
   {
      
      private var _navigator:HabboNavigator;
      
      private var _SafeStr_7595:TextFieldManager;
      
      private var _SafeStr_3241:_SafeCls_6144;
      
      public function TextSearchInputs(param1:HabboNavigator, param2:_SafeCls_5986)
      {
         super();
         _navigator = param1;
         var _loc3_:ITextFieldWindow = ITextFieldWindow(param2.findChildByName("search_str"));
         _SafeStr_7595 = new TextFieldManager(_navigator,_loc3_,35,searchRooms,_navigator.getText("navigator.search.info"));
         Util.setProc(param2,"search_but",onSearchButtonClick);
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            _SafeStr_3241 = param2.findChildByName("search_type") as _SafeCls_6144;
            var _loc4_:Array = [];
            _loc4_.push(_navigator.getText("${navigator.navisel.bydefault}"));
            null.push(_navigator.getText("${navigator.navisel.byowner}"));
            null.push(_navigator.getText("${navigator.navisel.byroomname}"));
            null.push(_navigator.getText("${navigator.navisel.bytag}"));
            null.push(_navigator.getText("${navigator.navisel.bygroupname}"));
            _SafeStr_3241.populate(null);
            _SafeStr_3241.selection = 0;
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_7595)
         {
            _SafeStr_7595.dispose();
            _SafeStr_7595 = null;
         }
         _navigator = null;
      }
      
      public function setText(param1:String, param2:int) : void
      {
         _SafeStr_7595.setText(param1);
         if(_SafeStr_3241 != null)
         {
            switch(param2 - 8)
            {
               case 0:
                  _SafeStr_3241.selection = 0;
                  break;
               case 1:
                  _SafeStr_3241.selection = 3;
                  break;
               case 2:
                  _SafeStr_3241.selection = 2;
                  break;
               case 5:
                  _SafeStr_3241.selection = 4;
                  break;
               case 12:
                  _SafeStr_3241.selection = 1;
            }
         }
      }
      
      private function onSearchButtonClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         searchRooms();
      }
      
      private function searchRooms() : void
      {
         var _loc1_:String = _SafeStr_7595.getText();
         if(_loc1_ == "")
         {
            return;
         }
         if(_SafeStr_3241 != null)
         {
            switch(_SafeStr_3241.selection)
            {
               case 0:
                  _navigator.mainViewCtrl.startSearch(5,8,_loc1_);
                  break;
               case 1:
                  _navigator.mainViewCtrl.startSearch(5,20,_loc1_);
                  break;
               case 2:
                  _navigator.mainViewCtrl.startSearch(5,10,_loc1_);
                  break;
               case 3:
                  _navigator.mainViewCtrl.startSearch(5,9,_loc1_);
                  break;
               case 4:
                  _navigator.mainViewCtrl.startSearch(5,13,_loc1_);
            }
         }
         else
         {
            _navigator.mainViewCtrl.startSearch(5,8,_loc1_);
         }
         _navigator.trackNavigationDataPoint("Search","search",_loc1_);
      }
      
      public function get searchStr() : TextFieldManager
      {
         return _SafeStr_7595;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeStr_3241 = "_-g1k"
 * @identifier _SafeStr_7595 = "_-82L"
 */
