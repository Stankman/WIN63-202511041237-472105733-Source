package com.sulake.habbo.ui.widget.poll
{
   import _SafePkg_1468._SafeCls_1983;
   import _SafePkg_1468._SafeCls_2009;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetPollMessage;
   
   public class PollContentDialog implements _SafeCls_6319
   {
      
      private var _SafeStr_2485:int = -1;
      
      private var _disposed:Boolean = false;
      
      private var _window:_SafeCls_6138;
      
      private var _SafeStr_6541:PollWidget;
      
      private var _SafeStr_6953:_SafeCls_6138;
      
      private var _SafeStr_9909:Boolean = false;
      
      private var _SafeStr_7503:Array;
      
      private var _SafeStr_2162:int = -1;
      
      private var _SafeStr_8563:int = 0;
      
      private var _SafeStr_8363:int = -1;
      
      private var _SafeStr_3506:Boolean = false;
      
      private var _SafeStr_7901:int = 0;
      
      private var _SafeStr_7174:_SafeCls_1983 = null;
      
      public function PollContentDialog(param1:int, param2:String, param3:Array, param4:PollWidget, param5:Boolean)
      {
         super();
         _SafeStr_2485 = param1;
         _SafeStr_7503 = param3;
         _SafeStr_6541 = param4;
         _SafeStr_3506 = param5;
         answerableQuestionCount();
         var _loc10_:XmlAsset = _SafeStr_6541.assets.getAssetByName("poll_question") as XmlAsset;
         if(_loc10_ != null)
         {
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc10_.content as XML) as _SafeCls_6138;
            var _loc8_:ITextWindow = _window.findChildByName("poll_question_headline") as ITextWindow;
            if(_loc8_)
            {
               null.text = param2;
            }
            _window.center();
            var _loc7_:_SafeCls_5959 = _window.findChildByName("header_button_close");
            if(_loc7_ != null)
            {
               null.addEventListener("WME_CLICK",onClose);
            }
            var _loc9_:_SafeCls_5959 = _window.findChildByName("poll_question_button_ok");
            if(_loc9_ != null)
            {
               null.addEventListener("WME_CLICK",onOk);
            }
            var _loc6_:_SafeCls_5959 = _window.findChildByName("poll_question_cancel");
            if(_loc6_ != null)
            {
               null.addEventListener("WME_CLICK",onCancel);
            }
         }
      }
      
      public function start() : void
      {
         if(!_SafeStr_9909)
         {
            _SafeStr_9909 = true;
            nextQuestion();
         }
      }
      
      private function onClose(param1:_SafeCls_5966) : void
      {
         showCancelConfirm();
      }
      
      private function onOk(param1:_SafeCls_5966) : void
      {
         answerPollQuestion();
      }
      
      private function onCancel(param1:_SafeCls_5966) : void
      {
         showCancelConfirm();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6953)
         {
            _SafeStr_6953.dispose();
            _SafeStr_6953 = null;
         }
         _SafeStr_6541 = null;
         _SafeStr_7503 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function nextQuestion() : void
      {
         _SafeStr_7174 = getNextQuestion();
         if(_SafeStr_7174)
         {
            if(_window != null)
            {
               var _loc5_:ITextWindow = _window.findChildByName("poll_question_text") as ITextWindow;
               if(_loc5_ != null)
               {
                  null.text = _SafeStr_7174.questionText;
               }
               _loc5_ = _window.findChildByName("poll_question_number") as ITextWindow;
               if(_loc5_ != null)
               {
                  null.text = "${poll_question_number}";
                  var _loc2_:String = null.text;
                  _loc2_ = null.replace("%number%",_SafeStr_2162 + 1);
                  _loc2_ = null.replace("%count%",_SafeStr_8563);
                  null.text = null;
               }
               var _loc1_:_SafeCls_5986 = _window.findChildByName("poll_question_answer_container") as _SafeCls_5986;
               switch(_SafeStr_7174.questionType - 1)
               {
                  case 0:
                     populateRadionButtonType(null,_SafeStr_7174.questionChoices);
                     break;
                  case 1:
                     populateCheckBoxType(null,_SafeStr_7174.questionChoices);
                     break;
                  case 2:
                     populateTextLineType(null);
                     break;
                  case 3:
                     populateTextAreaType(null);
                     break;
                  default:
                     nextQuestion();
               }
               var _loc4_:IItemListWindow = _window.findChildByName("poll_content_wrapper") as IItemListWindow;
               if(_loc4_ != null)
               {
                  var _loc3_:int = null.scrollableRegion.height - null.visibleRegion.height;
                  _window.height += 0;
                  _window.center();
               }
            }
         }
         else
         {
            _SafeStr_6541.pollFinished(_SafeStr_2485);
         }
      }
      
      private function getNextQuestion() : _SafeCls_1983
      {
         var _loc1_:_SafeCls_1983 = null;
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_1983 = null;
         if(_SafeStr_3506 && _SafeStr_8363 >= 0 && _SafeStr_7901 != 0)
         {
            _loc1_ = _SafeStr_7503[_SafeStr_8363];
            _loc3_ = 0;
            while(_loc3_ < _loc1_.children.length)
            {
               _loc2_ = _loc1_.children[_loc3_];
               if(_loc2_ && _loc2_.questionCategory == _SafeStr_7901)
               {
                  _SafeStr_8363 = -1;
                  return _loc2_;
               }
               _loc3_++;
            }
         }
         _SafeStr_2162 = _SafeStr_2162 + 1;
         if(_SafeStr_2162 < _SafeStr_7503.length)
         {
            _SafeStr_8363 = _SafeStr_2162;
            return _SafeStr_7503[_SafeStr_2162];
         }
         return null;
      }
      
      private function populateRadionButtonType(param1:_SafeCls_5986, param2:Vector.<_SafeCls_2009>) : void
      {
         var _loc3_:XmlAsset = _SafeStr_6541.assets.getAssetByName("poll_answer_radiobutton_input") as XmlAsset;
         if(!_loc3_)
         {
            throw new Error("Asset for poll widget hot found: \"poll_answer_radiobutton_input\"!");
         }
         var _loc4_:_SafeCls_5986 = _SafeStr_6541.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_5986;
         if(_loc4_ != null)
         {
            populateSelectionList(param2,_loc4_);
            param1.addChild(_loc4_);
         }
      }
      
      private function resolveRadionButtonTypeAnswer(param1:_SafeCls_1983) : Array
      {
         var _loc3_:ISelectorWindow = null;
         var _loc4_:ISelectableWindow = null;
         var _loc5_:_SafeCls_2009 = null;
         var _loc2_:Array = [];
         if(_window != null)
         {
            _loc3_ = _window.findChildByName("poll_answer_selector") as ISelectorWindow;
            if(_loc3_)
            {
               _loc4_ = _loc3_.getSelected();
               if(_loc4_)
               {
                  _loc5_ = param1.questionChoices[_loc4_.id];
                  if(_SafeStr_3506)
                  {
                     _SafeStr_7901 = _loc5_.choiceType;
                  }
                  else
                  {
                     _SafeStr_7901 = 0;
                  }
                  _loc2_.push(_loc5_.value);
               }
            }
         }
         return _loc2_;
      }
      
      private function populateCheckBoxType(param1:_SafeCls_5986, param2:Vector.<_SafeCls_2009>) : void
      {
         var _loc3_:XmlAsset = _SafeStr_6541.assets.getAssetByName("poll_answer_checkbox_input") as XmlAsset;
         if(!_loc3_)
         {
            throw new Error("Asset for poll widget hot found: \"poll_answer_checkbox_input\"!");
         }
         var _loc4_:_SafeCls_5986 = _SafeStr_6541.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_5986;
         if(_loc4_ != null)
         {
            populateSelectionList(param2,_loc4_);
            param1.addChild(_loc4_);
         }
      }
      
      private function resolveCheckBoxTypeAnswer(param1:_SafeCls_1983) : Array
      {
         var _loc5_:IItemListWindow = null;
         var _loc3_:int = 0;
         var _loc6_:_SafeCls_5986 = null;
         var _loc4_:_SafeCls_6016 = null;
         var _loc2_:Array = [];
         if(_window != null)
         {
            _loc5_ = _window.findChildByName("poll_answer_itemlist") as IItemListWindow;
            if(_loc5_ != null)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc5_.numListItems)
               {
                  _loc6_ = _loc5_.getListItemAt(_loc3_) as _SafeCls_5986;
                  if(_loc6_ != null)
                  {
                     _loc4_ = _loc6_.findChildByName("poll_answer_checkbox") as _SafeCls_6016;
                     if(_loc4_ != null)
                     {
                        if(_loc4_.testStateFlag(8))
                        {
                           _loc2_.push(param1.questionChoices[_loc3_].value);
                        }
                     }
                  }
                  _loc3_++;
               }
            }
         }
         return _loc2_;
      }
      
      private function populateSelectionList(param1:Vector.<_SafeCls_2009>, param2:_SafeCls_5986) : void
      {
         var _loc7_:_SafeCls_5986 = null;
         var _loc4_:int = 0;
         var _loc5_:ITextWindow = null;
         var _loc3_:_SafeCls_5959 = null;
         var _loc6_:IItemListWindow = param2.findChildByName("poll_answer_itemlist") as IItemListWindow;
         if(_loc6_ != null)
         {
            _loc7_ = param2.findChildByName("poll_answer_entity") as _SafeCls_5986;
            if(_loc7_ != null)
            {
               _loc4_ = 0;
               while(_loc4_ < param1.length - 1)
               {
                  (++_loc6_).addListItem(_loc7_.clone());
               }
               _loc4_ = 0;
               while(_loc4_ < param1.length)
               {
                  _loc7_ = _loc6_.getListItemAt(_loc4_) as _SafeCls_5986;
                  _loc5_ = _loc7_.findChildByName("poll_answer_entity_text") as ITextWindow;
                  if(_loc5_)
                  {
                     _loc5_.text = param1[_loc4_].choiceText;
                  }
                  _loc3_ = _loc7_.findChildByTag("POLL_SELECTABLE_ITEM");
                  if(_loc3_)
                  {
                     _loc3_.id = _loc4_;
                  }
                  _loc4_++;
               }
            }
         }
      }
      
      private function populateTextLineType(param1:_SafeCls_5986) : void
      {
         var _loc2_:XmlAsset = _SafeStr_6541.assets.getAssetByName("poll_answer_text_input") as XmlAsset;
         if(!_loc2_)
         {
            throw new Error("Asset for poll widget hot found: \"poll_answer_text_input\"!");
         }
         param1.addChild(_SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML));
      }
      
      private function resolveTextLineTypeAnswer() : Array
      {
         var _loc2_:ITextWindow = null;
         var _loc1_:Array = [];
         if(_window != null)
         {
            _loc2_ = _window.findChildByName("poll_answer_input") as ITextWindow;
            if(_loc2_ != null)
            {
               _loc1_.push(_loc2_.text);
            }
            return _loc1_;
         }
         throw new Error("Invalid or disposed poll dialog!");
      }
      
      private function populateTextAreaType(param1:_SafeCls_5986) : void
      {
         populateTextLineType(param1);
      }
      
      private function resolveTextAreaTypeAnswer() : Array
      {
         return resolveTextLineTypeAnswer();
      }
      
      private function cancelPoll() : void
      {
         _SafeStr_6541.pollCancelled(_SafeStr_2485);
      }
      
      private function answerPollQuestion() : void
      {
         var answerArray:Array;
         var answers:Array;
         var message:RoomWidgetPollMessage;
         var answerValue:int;
         var question:_SafeCls_1983 = null;
         if(_SafeStr_3506 && _SafeStr_7174)
         {
            question = _SafeStr_7174;
         }
         else
         {
            question = _SafeStr_7503[_SafeStr_2162];
         }
         _SafeStr_7901 = 0;
         switch(question.questionType - 1)
         {
            case 0:
               answerArray = resolveRadionButtonTypeAnswer(question);
               break;
            case 1:
               answerArray = resolveCheckBoxTypeAnswer(question);
               if(answerArray.length < 0)
               {
                  _SafeStr_6541.windowManager.alert("${win_error}","${poll_alert_answer_missing}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
                  {
                     param1.dispose();
                  });
                  return;
               }
               if(answerArray.length > question.questionChoices.length)
               {
                  _SafeStr_6541.windowManager.alert("${win_error}","${poll_alert_invalid_selection}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
                  {
                     param1.dispose();
                  });
                  return;
               }
               break;
            case 2:
               answerArray = resolveTextLineTypeAnswer();
               break;
            case 3:
               answerArray = resolveTextAreaTypeAnswer();
               break;
            default:
               throw new Error("Unknown poll question type: " + question.questionType + "!");
         }
         answers = [];
         message = new RoomWidgetPollMessage("RWPM_ANSWER",_SafeStr_2485);
         message.questionId = question.questionId;
         if(question.questionChoices.length > 0)
         {
            for each(answerValue in answerArray)
            {
               answers.push(answerValue);
            }
         }
         else
         {
            answers.push(answerArray);
         }
         message.answers = answers;
         _SafeStr_6541.messageListener.processWidgetMessage(message);
         nextQuestion();
      }
      
      private function showCancelConfirm() : void
      {
         var _loc4_:XmlAsset = null;
         if(!_SafeStr_6953)
         {
            _loc4_ = _SafeStr_6541.assets.getAssetByName("poll_cancel_confirm") as XmlAsset;
            _SafeStr_6953 = _SafeStr_6541.windowManager.buildFromXML(_loc4_.content as XML,2) as _SafeCls_6138;
            _SafeStr_6953.center();
            var _loc2_:_SafeCls_5959 = _SafeStr_6953.findChildByName("header_button_close");
            var _loc3_:_SafeCls_5959 = _SafeStr_6953.findChildByName("poll_cancel_confirm_button_ok");
            var _loc1_:_SafeCls_5959 = _SafeStr_6953.findChildByName("poll_cancel_confirm_button_cancel");
         }
      }
      
      private function hideCancelConfirm() : void
      {
         if(_SafeStr_6953 != null)
         {
            _SafeStr_6953.dispose();
            _SafeStr_6953 = null;
         }
      }
      
      private function onCancelPollClose(param1:_SafeCls_5966) : void
      {
         hideCancelConfirm();
      }
      
      private function onCancelPollOk(param1:_SafeCls_5966) : void
      {
         hideCancelConfirm();
         cancelPoll();
      }
      
      private function onCancelPollCancel(param1:_SafeCls_5966) : void
      {
         hideCancelConfirm();
      }
      
      private function answerableQuestionCount() : void
      {
         _SafeStr_8563 = _SafeStr_7503.length;
         for each(var _loc1_ in _SafeStr_7503)
         {
            if(_loc1_.children.length > 0)
            {
               _SafeStr_8563 = _SafeStr_8563 + 1;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1983 = "_-V1T"
 * @identifier _SafeCls_2009 = "_-k12"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6319 = "_-62I"
 * @identifier _SafePkg_1468 = "_-O2N"
 * @identifier _SafeStr_2162 = "_-K13"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3506 = "_-zM"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6953 = "_-N2C"
 * @identifier _SafeStr_7174 = "_-h1u"
 * @identifier _SafeStr_7503 = "_-W1a"
 * @identifier _SafeStr_7901 = "_-H2W"
 * @identifier _SafeStr_8363 = "_-qW"
 * @identifier _SafeStr_8563 = "_-O1d"
 * @identifier _SafeStr_9909 = "_-oR"
 */
