package com.sulake.habbo.avatar.view
{
   import _SafePkg_283._SafeCls_471;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.avatar.AvatarEditorView;
   import com.sulake.habbo.avatar.HabboAvatarEditorManager;
   
   public class AvatarEditorNameChangeView
   {
      
      private static var NAME_SUGGESTION_BG_COLOR:uint = 13232628;
      
      private static var NAME_SUGGESTION_BG_COLOR_OVER:uint = 11129827;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_6663:AvatarEditorView;
      
      private var _SafeStr_2590:HabboAvatarEditorManager;
      
      private var _SafeStr_8338:AvatarEditorNameSuggestionListRenderer;
      
      private var _checkedName:String;
      
      private var _pendingName:String;
      
      private var _SafeStr_8037:Boolean = false;
      
      public function AvatarEditorNameChangeView(param1:AvatarEditorView, param2:int, param3:int)
      {
         super();
         _SafeStr_6663 = param1;
         _SafeStr_2590 = _SafeStr_6663.editor.manager;
         _window = _SafeCls_6138(_SafeStr_2590.windowManager.buildFromXML(XML(new HabboAvatarEditorCom.avatar_editor_name_change())));
         _window.x = param2;
         var _loc4_:int = int(_SafeStr_2590.windowManager.getDesktop(1).width);
         if(_window.x + _window.width > _loc4_)
         {
            _window.x = _loc4_ - _window.width;
         }
         _window.y = param3;
         initControls();
      }
      
      private function initControls() : void
      {
         _window.procedure = windowEventHandler;
         var _loc1_:_SafeCls_5973 = _window.findChildByName("select_name_button") as _SafeCls_5973;
         if(_loc1_)
         {
            _loc1_.disable();
         }
      }
      
      public function focus() : void
      {
         _window.activate();
      }
      
      public function nameCheckWaitBegin() : void
      {
         var _loc1_:_SafeCls_5959 = null;
         if(_window && !_window.disposed)
         {
            _loc1_ = _window.findChildByName("select_name_button");
            if(_loc1_)
            {
               _loc1_.disable();
            }
            _loc1_ = _window.findChildByName("check_name_button");
            if(_loc1_)
            {
               _loc1_.disable();
            }
            _loc1_ = _window.findChildByName("input");
            if(_loc1_)
            {
               _loc1_.disable();
            }
            _loc1_ = _window.findChildByName("info_text");
            if(_loc1_)
            {
               _loc1_.caption = _SafeStr_2590.localization.getLocalization("help.tutorial.name.wait_while_checking");
            }
         }
         _SafeStr_8037 = true;
      }
      
      private function windowEventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:_SafeCls_5959 = null;
         var _loc4_:ITextFieldWindow = null;
         if(!_SafeStr_8037)
         {
            if(param1.type == "WE_CHANGE")
            {
               if(param2.name == "input")
               {
                  _loc3_ = _window.findChildByName("select_name_button");
                  _loc4_ = param2 as ITextFieldWindow;
                  if(_loc3_ && _loc4_)
                  {
                     if(_loc4_.text.length > 2)
                     {
                        _loc3_.enable();
                     }
                     else
                     {
                        _loc3_.disable();
                     }
                  }
               }
            }
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc5_:* = param2.name;
         if("check_name_button" === _loc5_)
         {
            _SafeStr_2590.handler.checkName(getName());
            nameCheckWaitBegin();
         }
      }
      
      private function getName() : String
      {
         var _loc1_:ITextFieldWindow = null;
         if(_window)
         {
            _loc1_ = _window.findChildByName("input") as ITextFieldWindow;
            if(_loc1_)
            {
               return _loc1_.text;
            }
         }
         return null;
      }
      
      public function set checkedName(param1:String) : void
      {
         _checkedName = param1;
         if(_pendingName == _checkedName)
         {
            return;
         }
         setNameAvailableView();
      }
      
      public function setNameAvailableView() : void
      {
         if(_window == null)
         {
            return;
         }
         nameCheckWaitEnd(true);
         var _loc2_:ITextWindow = _window.findChildByName("info_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_2590.localization.registerParameter("help.tutorial.name.available","name",_checkedName);
         _loc2_.text = _SafeStr_2590.localization.getLocalization("help.tutorial.name.available");
         var _loc3_:ITextFieldWindow = _window.findChildByName("input") as ITextFieldWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.text = _checkedName;
         var _loc1_:_SafeCls_5986 = _window.findChildByName("suggestions") as _SafeCls_5986;
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = false;
      }
      
      public function setNameNotAvailableView(param1:int, param2:String, param3:Array) : void
      {
         nameCheckWaitEnd(false);
         _pendingName = null;
         _checkedName = null;
         if(_window == null)
         {
            return;
         }
         var _loc5_:ITextWindow = _window.findChildByName("info_text") as ITextWindow;
         if(_loc5_ == null)
         {
            return;
         }
         switch(param1)
         {
            case _SafeCls_471._SafeStr_3845:
               _SafeStr_2590.localization.registerParameter("help.tutorial.name.taken","name",param2);
               _loc5_.text = _SafeStr_2590.localization.getLocalization("help.tutorial.name.taken");
               break;
            case _SafeCls_471._SafeStr_3829:
               _SafeStr_2590.localization.registerParameter("help.tutorial.name.invalid","name",param2);
               _loc5_.text = _SafeStr_2590.localization.getLocalization("help.tutorial.name.invalid");
               break;
            case _SafeCls_471._SafeStr_3838:
               _loc5_.text = _SafeStr_2590.localization.getLocalization("help.tutorial.name.long");
               break;
            case _SafeCls_471._SafeStr_3841:
               _loc5_.text = _SafeStr_2590.localization.getLocalization("help.tutorial.name.short");
               break;
            case _SafeCls_471._SafeStr_3989:
               _loc5_.text = _SafeStr_2590.localization.getLocalization("help.tutorial.name.change_not_allowed");
               break;
            case _SafeCls_471._SafeStr_3897:
               _loc5_.text = _SafeStr_2590.localization.getLocalization("help.tutorial.name.merge_hotel_down");
               break;
            case _SafeCls_471._SafeStr_3834:
         }
         var _loc4_:_SafeCls_5986 = _window.findChildByName("suggestions") as _SafeCls_5986;
         if(_loc4_ == null)
         {
            return;
         }
         if(param1 == _SafeCls_471._SafeStr_3897 || param1 == _SafeCls_471._SafeStr_3989)
         {
            _loc4_.visible = false;
            return;
         }
         _loc4_.visible = true;
         _SafeStr_8338 = new AvatarEditorNameSuggestionListRenderer(_SafeStr_2590);
         var _loc7_:int = _SafeStr_8338.render(param3,_loc4_);
         var _loc8_:int = 0;
         while(0 < _loc4_.numChildren)
         {
            var _loc6_:_SafeCls_5959 = _loc4_.getChildAt(0);
            _loc6_.color = NAME_SUGGESTION_BG_COLOR;
            null.addEventListener("WME_CLICK",nameSelected);
            null.addEventListener("WME_OVER",nameOver);
            null.addEventListener("WME_OUT",nameOut);
            _loc8_++;
         }
      }
      
      public function nameCheckWaitEnd(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_5959 = null;
         if(_window && !_window.disposed)
         {
            if(param1)
            {
               _loc2_ = _window.findChildByName("select_name_button");
               if(_loc2_)
               {
                  _loc2_.enable();
               }
            }
            _loc2_ = _window.findChildByName("check_name_button");
            if(_loc2_)
            {
               _loc2_.enable();
            }
            _loc2_ = _window.findChildByName("input");
            if(_loc2_)
            {
               _loc2_.enable();
            }
         }
         _SafeStr_8037 = false;
      }
      
      public function setNormalView() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:ITextWindow = _window.findChildByName("info_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = _SafeStr_2590.localization.getLocalization("help.tutorial.name.info");
         var _loc1_:_SafeCls_5986 = _window.findChildByName("suggestions") as _SafeCls_5986;
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.visible = false;
      }
      
      private function nameSelected(param1:WindowMouseEvent) : void
      {
         nameCheckWaitEnd(true);
         var _loc4_:ITextWindow = param1.target as ITextWindow;
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:String = _loc4_.text;
         setNormalView();
         var _loc2_:ITextFieldWindow = _window.findChildByName("input") as ITextFieldWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = _loc3_;
      }
      
      private function nameOver(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = param1.target as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.color = NAME_SUGGESTION_BG_COLOR_OVER;
         }
      }
      
      private function nameOut(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextWindow = param1.target as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.color = NAME_SUGGESTION_BG_COLOR;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_471 = "_-02E"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafePkg_283 = "_-E2l"
 * @identifier _SafeStr_2590 = "_-H1t"
 * @identifier _SafeStr_3829 = "_-lk"
 * @identifier _SafeStr_3834 = "_-F19"
 * @identifier _SafeStr_3838 = "_-r14"
 * @identifier _SafeStr_3841 = "_-T1Y"
 * @identifier _SafeStr_3845 = "_-LM"
 * @identifier _SafeStr_3897 = "_-K2c"
 * @identifier _SafeStr_3989 = "_-b1I"
 * @identifier _SafeStr_6663 = "_-2f"
 * @identifier _SafeStr_8037 = "_-12R"
 * @identifier _SafeStr_8338 = "_-NS"
 */
