package com.sulake.habbo.ui.widget.chooser.newusers
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.ui.widget.chooser.ChooserItem;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   
   public class NewUsersView
   {
      
      public static var COLUMN_USER_NAME:String = "name";
      
      public static var COLUMN_TYPE:String = "type";
      
      private var _SafeStr_6541:NewUsersChooserWidget;
      
      private var _SafeStr_2752:String;
      
      private var _SafeStr_7049:TableView;
      
      private var _window:_SafeCls_6138;
      
      private var _ignoreListeners:Boolean;
      
      public function NewUsersView(param1:NewUsersChooserWidget, param2:String)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_2752 = param2;
      }
      
      public function dispose() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function isOpen() : Boolean
      {
         return _window != null && Boolean(_window.visible);
      }
      
      private function createWindow() : void
      {
         var _loc1_:XmlAsset = XmlAsset(_SafeStr_6541.assets.getAssetByName("new_user_chooser_view"));
         if(_loc1_ == null)
         {
            return;
         }
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_6138;
         if(_window == null)
         {
            return;
         }
         _window.caption = _SafeStr_2752;
         createTable();
         closeButton.addEventListener("WME_CLICK",onClose);
         searchTextInput.addEventListener("WE_CHANGE",onSearchChanged);
         typeDropdown.addEventListener("WE_SELECTED",onTypeChanged);
         clearButton.addEventListener("WME_CLICK",onClearClicked);
         if(_window.parent != null)
         {
            _window.x = _window.parent.width - _window.width - 10;
            _window.y = 10;
         }
      }
      
      private function onClearClicked(param1:WindowMouseEvent) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         searchTextInput.text = "";
         onSearchChanged(null);
      }
      
      private function onTypeChanged(param1:_SafeCls_5966) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         populateWithFilters();
      }
      
      private function onSearchChanged(param1:_SafeCls_5966) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         var _loc2_:String = searchTextInput.text;
         clearButton.visible = _loc2_.length > 0;
         textPlaceholder.visible = _loc2_.length == 0;
         populateWithFilters();
      }
      
      public function onItemsChanged() : void
      {
         if(_SafeStr_6541 == null)
         {
            return;
         }
         if(_window == null)
         {
            createWindow();
         }
         populateWithFilters();
      }
      
      private function populateWithFilters() : void
      {
         var _loc3_:String = searchTextInput.text.toLowerCase();
         var _loc2_:int = typeDropdown.selection;
         if(_loc2_ == 3)
         {
            _loc2_ = 4;
         }
         var _loc1_:Array = [];
         for each(var _loc4_ in _SafeStr_6541.items)
         {
            if(!(_loc3_.length > 0 && _loc4_.lowerCaseName.indexOf(_loc3_) == -1))
            {
               if(!(_loc2_ > 0 && _loc4_.type != _loc2_))
               {
                  _loc1_.push(_loc4_);
               }
            }
         }
         populate(_loc1_);
         amountIndicator.text = _SafeStr_6541.localizations.getLocalizationWithParams("new_user_chooser.amount_indicator","","amount",_loc1_.length);
      }
      
      private function populate(param1:Array) : void
      {
         var _loc2_:Vector.<ITableObject> = new Vector.<ITableObject>();
         for each(var _loc3_ in param1)
         {
            _loc2_.push(new NewUsersChooserTableObject(_loc3_));
         }
         _SafeStr_7049.setObjects(_loc2_);
      }
      
      private function createTable() : void
      {
         _SafeStr_7049 = new TableView(_SafeStr_6541.windowManager,tableViewContainer,true);
         var _loc1_:Array = [new TableColumn(COLUMN_USER_NAME,localize("new_user_chooser.col.name"),0.65,"left"),new TableColumn(COLUMN_TYPE,localize("new_user_chooser.col.type"),0.35,"left")];
         _SafeStr_7049.initialize(Vector.<TableColumn>(_loc1_),true,true);
         _SafeStr_7049.onRowClickedCallback = onListItemClicked;
      }
      
      private function hideWindow() : void
      {
         if(_window != null)
         {
            _SafeStr_7049.dispose();
            _SafeStr_7049 = null;
            _window.dispose();
            _window = null;
         }
      }
      
      private function onListItemClicked(param1:NewUsersChooserTableObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:ChooserItem = param1.chooserItem;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_6541.choose(_loc2_.id,_loc2_.category);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hideWindow();
      }
      
      public function localize(param1:String) : String
      {
         return _SafeStr_6541.localizations.getLocalization(param1,param1);
      }
      
      private function get closeButton() : _SafeCls_5959
      {
         return _window.findChildByTag("close");
      }
      
      private function get tableViewContainer() : _SafeCls_5986
      {
         return _window.findChildByName("table_container") as _SafeCls_5986;
      }
      
      private function get textPlaceholder() : ITextWindow
      {
         return _window.findChildByName("search_placeholder") as ITextWindow;
      }
      
      private function get searchTextInput() : ITextFieldWindow
      {
         return _window.findChildByName("text_input") as ITextFieldWindow;
      }
      
      private function get typeDropdown() : _SafeCls_6144
      {
         return _window.findChildByName("type_dropdown") as _SafeCls_6144;
      }
      
      private function get clearButton() : _SafeCls_5986
      {
         return _window.findChildByName("clear_button") as _SafeCls_5986;
      }
      
      private function get amountIndicator() : ITextWindow
      {
         return _window.findChildByName("amount_indicator") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_7049 = "_-q1P"
 */
