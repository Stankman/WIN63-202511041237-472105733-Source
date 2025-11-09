package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class IlluminaInputWidget implements IIlluminaInputWidget
   {
      
      public static const TYPE:String = "illumina_input";
      
      private static const _SafeStr_10815:String = "illumina_input:button_caption";
      
      private static const _SafeStr_10859:String = "illumina_input:empty_message";
      
      private static const MULTILINE_KEY:String = "illumina_input:multiline";
      
      private static const MAX_CHARS_KEY:String = "illumina_input:max_chars";
      
      private static const SINGLE_LINE_HEIGHT:int = 28;
      
      private static const BUTTON_CAPTION_DEFAULT:PropertyStruct = new PropertyStruct("illumina_input:button_caption","${widgets.chatinput.say}","String");
      
      private static const EMPTY_MESSAGE_DEFAULT:PropertyStruct = new PropertyStruct("illumina_input:empty_message","","String");
      
      private static const MULTILINE_DEFAULT:PropertyStruct = new PropertyStruct("illumina_input:multiline",false,"Boolean");
      
      private static const MAX_CHARS_DEFAULT:PropertyStruct = new PropertyStruct("illumina_input:max_chars",0,"int");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _submitButton:_SafeCls_5973;
      
      private var _SafeStr_6555:ITextFieldWindow;
      
      private var _emptyMessageLabel:ILabelWindow;
      
      private var _SafeStr_8840:IIlluminaInputHandler;
      
      public function IlluminaInputWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("illumina_input_xml").content as XML) as _SafeCls_5986;
         _SafeStr_2622.width = _SafeStr_6691.width;
         _submitButton = _SafeStr_2622.findChildByName("submit") as _SafeCls_5973;
         _SafeStr_6555 = _SafeStr_2622.findChildByName("input") as ITextFieldWindow;
         _emptyMessageLabel = _SafeStr_2622.findChildByName("empty_message") as ILabelWindow;
         buttonCaption = String(BUTTON_CAPTION_DEFAULT.value);
         emptyMessage = String(EMPTY_MESSAGE_DEFAULT.value);
         multiline = Boolean(MULTILINE_DEFAULT.value);
         maxChars = int(MAX_CHARS_DEFAULT.value);
         refresh();
         _SafeStr_2622.procedure = widgetProcedure;
         _SafeStr_6691.rootWindow = _SafeStr_2622;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6555 != null)
            {
               _SafeStr_6555 = null;
            }
            _submitButton = null;
            _emptyMessageLabel = null;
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
         return EmptyIterator.INSTANCE;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(BUTTON_CAPTION_DEFAULT.withValue(buttonCaption));
         _loc1_.push(EMPTY_MESSAGE_DEFAULT.withValue(emptyMessage));
         _loc1_.push(MULTILINE_DEFAULT.withValue(multiline));
         _loc1_.push(MAX_CHARS_DEFAULT.withValue(maxChars));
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
            switch(_loc2_.key)
            {
               case "illumina_input:button_caption":
                  buttonCaption = String(_loc2_.value);
                  break;
               case "illumina_input:empty_message":
                  emptyMessage = String(_loc2_.value);
                  break;
               case "illumina_input:multiline":
                  multiline = Boolean(_loc2_.value);
                  break;
               case "illumina_input:max_chars":
                  maxChars = int(_loc2_.value);
            }
         }
      }
      
      public function get buttonCaption() : String
      {
         return _submitButton.caption;
      }
      
      public function set buttonCaption(param1:String) : void
      {
         _submitButton.caption = param1;
         _submitButton.visible = param1 != null && param1.length > 0;
         refresh();
      }
      
      public function get emptyMessage() : String
      {
         return _emptyMessageLabel.caption;
      }
      
      public function set emptyMessage(param1:String) : void
      {
         _emptyMessageLabel.caption = param1;
      }
      
      public function get multiline() : Boolean
      {
         return _SafeStr_6555.multiline;
      }
      
      public function set multiline(param1:Boolean) : void
      {
         _SafeStr_6555.multiline = param1;
         _SafeStr_2622.setParamFlag(2048,param1);
         _SafeStr_2622.height = param1 ? _SafeStr_6691.height : 28;
      }
      
      public function get maxChars() : int
      {
         return _SafeStr_6555.maxChars;
      }
      
      public function set maxChars(param1:int) : void
      {
         _SafeStr_6555.maxChars = param1;
      }
      
      public function get message() : String
      {
         return _SafeStr_6555.caption;
      }
      
      public function set message(param1:String) : void
      {
         _SafeStr_6555.caption = param1;
         refresh();
      }
      
      public function get submitHandler() : IIlluminaInputHandler
      {
         return _SafeStr_8840;
      }
      
      public function set submitHandler(param1:IIlluminaInputHandler) : void
      {
         _SafeStr_8840 = param1;
      }
      
      private function widgetProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         switch(param1.type)
         {
            case "WE_CHANGE":
               if(param2 == _SafeStr_6555)
               {
                  refresh();
               }
               break;
            case "WKE_KEY_DOWN":
               if(param2 == _SafeStr_6555 && WindowKeyboardEvent(param1).charCode == 13 && Boolean(_submitButton.visible))
               {
                  submitMessage();
               }
               break;
            case "WME_CLICK":
               if(param2 == _submitButton)
               {
                  submitMessage();
               }
         }
      }
      
      private function submitMessage() : void
      {
         if(_SafeStr_8840 != null)
         {
            _SafeStr_8840.onInput(_SafeStr_6691,message);
         }
      }
      
      private function refresh() : void
      {
         _emptyMessageLabel.visible = _SafeStr_6555.length == 0;
         _SafeStr_6555.width = (_submitButton.visible ? _submitButton.x : int(_SafeStr_2622.width)) - _SafeStr_6555.x * 2;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_6555 = "_-n15"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_8840 = "_-4w"
 * @identifier _SafeStr_10815 = "_-HK"
 * @identifier _SafeStr_10859 = "_-co"
 */
