.class public Lcom/yanhua/femv2/fragment/RongConversationFragment;
.super Lio/rong/imkit/fragment/UriFragment;
.source "RongConversationFragment.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;
.implements Lio/rong/imkit/IExtensionClickListener;
.implements Lio/rong/imkit/plugin/location/IUserInfoProvider;
.implements Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;
    }
.end annotation


# static fields
.field private static final DEFAULT_HISTORY_MESSAGE_COUNT:I = 0x1e

.field private static final DEFAULT_REMOTE_MESSAGE_COUNT:I = 0xa

.field private static final LIST_STATE:Ljava/lang/String; = "listState"

.field private static final NEW_MESSAGE_COUNT:Ljava/lang/String; = "newMessageCount"

.field private static final REQUEST_CODE_ASK_PERMISSIONS:I = 0x64

.field private static final REQUEST_CODE_LOCATION_SHARE:I = 0x65

.field private static final REQUEST_CS_LEAVEL_MESSAGE:I = 0x66

.field public static final SCROLL_MODE_BOTTOM:I = 0x3

.field public static final SCROLL_MODE_NORMAL:I = 0x1

.field public static final SCROLL_MODE_TOP:I = 0x2

.field private static final SHOW_UNREAD_MESSAGE_COUNT:I = 0xa

.field private static final TAG:Ljava/lang/String; = "RCFragment"

.field private static final TIP_DEFAULT_MESSAGE_COUNT:I = 0x2

.field private static final TRANS_SEND_LAST_DES_INDEX_KEY:Ljava/lang/String; = "trans_send_last_des_index_key"

.field private static final UN_READ_COUNT:Ljava/lang/String; = "unReadCount"


# instance fields
.field private final CS_HUMAN_MODE_CUSTOMER_EXPIRE:I

.field private final CS_HUMAN_MODE_SEAT_EXPIRE:I

.field private clickAction:Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

.field private csEnterTime:J

.field private csEvaluate:Z

.field customServiceListener:Lio/rong/imlib/ICustomServiceListener;

.field private finishing:Z

.field private getmLastCustomMsgId:I

.field private indexMessageTime:J

.field private mCSNeedToQuit:Z

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mCurrentConversationInfo:Lio/rong/imkit/model/ConversationInfo;

.field private mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

.field private mCustomUserInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

.field private mDraft:Ljava/lang/String;

.field private mEditTextString:Ljava/lang/String;

.field private mEnableMention:Z

.field private mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

.field private mHasMoreLocalMessagesDown:Z

.field private mHasMoreLocalMessagesUp:Z

.field private mIsViceToggle:Z

.field private mKitReceiver:Lio/rong/imkit/RongKitReceiver;

.field private mLangOptionView:Landroid/widget/TextView;

.field private mLangOptions:[Ljava/lang/String;

.field private mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

.field private mLastDesIndex:I

.field private mLastMentionMsgId:I

.field private mLastTouchY:F

.field private mList:Lio/rong/imkit/widget/AutoRefreshListView;

.field private mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

.field private mListViewState:Landroid/os/Parcelable;

.field private mLocationShareParticipants:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mMsgListView:Landroid/view/View;

.field private mNewMessageBtn:Landroid/widget/ImageButton;

.field private mNewMessageCount:I

.field private mNewMessageTextView:Landroid/widget/TextView;

.field private mNotificationContainer:Landroid/widget/LinearLayout;

.field private mOffsetLimit:F

.field private mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

.field protected mPublicServiceProfile:Lio/rong/imlib/model/PublicServiceProfile;

.field private mReadRec:Z

.field private mRongExtension:Lio/rong/imkit/RongExtension;

.field private mSavedInstanceState:Landroid/os/Bundle;

.field private mSyncReadStatus:Z

.field private mSyncReadStatusMsgTime:J

.field private mTargetId:Ljava/lang/String;

.field private mTransAndSendLayout:Landroid/widget/LinearLayout;

.field private mTransAndSendView:Landroid/view/View;

.field private mUnReadCount:I

.field private mUnreadMsgCountTv:Landroid/widget/TextView;

.field private mUnreadMsgLayout:Landroid/widget/LinearLayout;

.field private mUpDirection:Z

.field private moreActionStateListener:Lio/rong/imkit/actions/OnMoreActionStateListener;

.field private robotType:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 338
    invoke-direct {p0}, Lio/rong/imkit/fragment/UriFragment;-><init>()V

    const/4 v0, 0x0

    .line 154
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->finishing:Z

    const/4 v1, 0x1

    .line 186
    iput-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mHasMoreLocalMessagesUp:Z

    .line 187
    iput-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mHasMoreLocalMessagesDown:Z

    .line 190
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCSNeedToQuit:Z

    .line 199
    iput v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->CS_HUMAN_MODE_CUSTOMER_EXPIRE:I

    .line 200
    iput v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->CS_HUMAN_MODE_SEAT_EXPIRE:I

    .line 201
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mIsViceToggle:Z

    const/4 v0, -0x1

    .line 209
    iput v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getmLastCustomMsgId:I

    .line 210
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$1;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    .line 228
    iput-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->robotType:Z

    .line 230
    iput-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->csEvaluate:Z

    .line 231
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$2;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I
    .locals 0

    .line 144
    iget p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUnReadCount:I

    return p0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/fragment/RongConversationFragment;II)V
    .locals 0

    .line 144
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->startTimer(II)V

    return-void
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I
    .locals 0

    .line 144
    iput p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUnReadCount:I

    return p1
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)V
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->csQuitEvaluate(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)V
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->csQuit(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/CSEvaluateDialog;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog;
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lcom/bigkoo/pickerview/view/OptionsPickerView;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)[Ljava/lang/String;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLangOptions:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I
    .locals 0

    .line 144
    iget p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastDesIndex:I

    return p0
.end method

.method static synthetic access$1602(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I
    .locals 0

    .line 144
    iput p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastDesIndex:I

    return p1
.end method

.method static synthetic access$1700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEditTextString:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/TextView;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLangOptionView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z
    .locals 0

    .line 144
    iget-boolean p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mHasMoreLocalMessagesUp:Z

    return p0
.end method

.method static synthetic access$1902(Lcom/yanhua/femv2/fragment/RongConversationFragment;Z)Z
    .locals 0

    .line 144
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mHasMoreLocalMessagesUp:Z

    return p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/LinearLayout;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUnreadMsgLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/lang/String;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V
    .locals 0

    .line 144
    invoke-direct/range {p0 .. p5}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    return-void
.end method

.method static synthetic access$2300(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V
    .locals 0

    .line 144
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$2400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z
    .locals 0

    .line 144
    iget-boolean p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mHasMoreLocalMessagesDown:Z

    return p0
.end method

.method static synthetic access$2402(Lcom/yanhua/femv2/fragment/RongConversationFragment;Z)Z
    .locals 0

    .line 144
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mHasMoreLocalMessagesDown:Z

    return p1
.end method

.method static synthetic access$2500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)J
    .locals 2

    .line 144
    iget-wide v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    return-wide v0
.end method

.method static synthetic access$2502(Lcom/yanhua/femv2/fragment/RongConversationFragment;J)J
    .locals 0

    .line 144
    iput-wide p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    return-wide p1
.end method

.method static synthetic access$2600(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/ImageButton;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/TextView;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I
    .locals 0

    .line 144
    iget p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    return p0
.end method

.method static synthetic access$2802(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I
    .locals 0

    .line 144
    iput p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    return p1
.end method

.method static synthetic access$2902(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I
    .locals 0

    .line 144
    iput p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getmLastCustomMsgId:I

    return p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    return-object p0
.end method

.method static synthetic access$3002(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mDraft:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Ljava/util/List;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLocationShareParticipants:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$3102(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLocationShareParticipants:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$3200(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getNameFromCache(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3300(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/os/Bundle;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSavedInstanceState:Landroid/os/Bundle;

    return-object p0
.end method

.method static synthetic access$3400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z
    .locals 0

    .line 144
    iget-boolean p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mReadRec:Z

    return p0
.end method

.method static synthetic access$3500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z
    .locals 0

    .line 144
    iget-boolean p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSyncReadStatus:Z

    return p0
.end method

.method static synthetic access$3600(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 0

    .line 144
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getLastMentionedMessageId(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/TextView;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUnreadMsgCountTv:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3800(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/widget/AbsListView$OnScrollListener;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    return-object p0
.end method

.method static synthetic access$3900(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)V
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->csQuitEvaluateButtonClick(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imlib/CustomServiceConfig;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/model/Event$PlayAudioEvent;)V
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->handleAudioPlayEvent(Lio/rong/imkit/model/Event$PlayAudioEvent;)V

    return-void
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/CustomServiceConfig;)Lio/rong/imlib/CustomServiceConfig;
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    return-object p1
.end method

.method static synthetic access$4100(Lcom/yanhua/femv2/fragment/RongConversationFragment;)I
    .locals 0

    .line 144
    iget p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastMentionMsgId:I

    return p0
.end method

.method static synthetic access$4102(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)I
    .locals 0

    .line 144
    iput p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastMentionMsgId:I

    return p1
.end method

.method static synthetic access$4200(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Landroid/os/Parcelable;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListViewState:Landroid/os/Parcelable;

    return-object p0
.end method

.method static synthetic access$4300(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/util/List;)V
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->sendReadReceiptResponseIfNeeded(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$4400(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 144
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->filterMessage(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z
    .locals 0

    .line 144
    iget-boolean p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->robotType:Z

    return p0
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/fragment/RongConversationFragment;Z)Z
    .locals 0

    .line 144
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->robotType:Z

    return p1
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z
    .locals 0

    .line 144
    iget-boolean p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->csEvaluate:Z

    return p0
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/fragment/RongConversationFragment;Z)Z
    .locals 0

    .line 144
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->csEvaluate:Z

    return p1
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Lio/rong/imkit/RongExtension;
    .locals 0

    .line 144
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    return-object p0
.end method

.method static synthetic access$802(Lcom/yanhua/femv2/fragment/RongConversationFragment;Z)Z
    .locals 0

    .line 144
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCSNeedToQuit:Z

    return p1
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/fragment/RongConversationFragment;)Z
    .locals 0

    .line 144
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isActivityExist()Z

    move-result p0

    return p0
.end method

.method private csQuit(Ljava/lang/String;)V
    .locals 3

    .line 1337
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1338
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1341
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-nez v0, :cond_2

    .line 1342
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_3

    .line 1343
    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->robotType:Z

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onCustomServiceWarning(Ljava/lang/String;ZZ)V

    goto :goto_1

    .line 1346
    :cond_2
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    .line 1349
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1350
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/model/Event$CSTerminateEvent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lio/rong/imkit/model/Event$CSTerminateEvent;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_4
    return-void
.end method

.method private csQuitEvaluate(Ljava/lang/String;)V
    .locals 3

    .line 1378
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-nez v0, :cond_0

    .line 1379
    new-instance v0, Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lio/rong/imkit/widget/CSEvaluateDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 1380
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$31;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$31;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/CSEvaluateDialog;->setClickListener(Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;)V

    .line 1389
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$32;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$32;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 1397
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->showStar(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private csQuitEvaluateButtonClick(Ljava/lang/String;)V
    .locals 3

    .line 1356
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1357
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    .line 1358
    iput-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 1361
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1362
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1365
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 1366
    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->robotType:Z

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onCustomServiceWarning(Ljava/lang/String;ZZ)V

    goto :goto_0

    .line 1368
    :cond_2
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    .line 1371
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_3

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1372
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/model/Event$CSTerminateEvent;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lio/rong/imkit/model/Event$CSTerminateEvent;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method private destroy()V
    .locals 10

    .line 1417
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const/4 v3, 0x0

    move-object v4, v3

    check-cast v4, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {v0, v1, v2, v4}, Lio/rong/imkit/RongIM;->clearMessagesUnreadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 1418
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1419
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1422
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEnableMention:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1423
    :cond_1
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/mention/RongMentionManager;->destroyInstance(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 1426
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1427
    invoke-static {}, Lio/rong/imkit/manager/SendImageManager;->getInstance()Lio/rong/imkit/manager/SendImageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/manager/SendImageManager;->cancelSendingImages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 1428
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    move-object v2, v3

    check-cast v2, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/RongIM;->quitChatRoom(Ljava/lang/String;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 1431
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCSNeedToQuit:Z

    if-eqz v0, :cond_4

    .line 1432
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onStopCustomService(Ljava/lang/String;)V

    .line 1435
    :cond_4
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSyncReadStatus:Z

    if-eqz v0, :cond_6

    iget-wide v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSyncReadStatusMsgTime:J

    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-lez v2, :cond_6

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1436
    :cond_5
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v4

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    iget-wide v7, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSyncReadStatusMsgTime:J

    move-object v9, v3

    check-cast v9, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual/range {v4 .. v9}, Lio/rong/imlib/RongIMClient;->syncConversationReadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JLio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 1439
    :cond_6
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 1440
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->stopAudioThingsDependsOnVoipMode()V

    .line 1443
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mKitReceiver:Lio/rong/imkit/RongKitReceiver;

    if-eqz v0, :cond_7

    .line 1444
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mKitReceiver:Lio/rong/imkit/RongKitReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1447
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1450
    :cond_7
    :goto_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCurrentConversationInfo:Lio/rong/imkit/model/ConversationInfo;

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->unregisterConversationInfo(Lio/rong/imkit/model/ConversationInfo;)V

    .line 1451
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->quitLocationSharing()V

    .line 1452
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    move-object v1, v3

    check-cast v1, Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;

    invoke-virtual {v0, v1}, Lio/rong/imkit/plugin/location/LocationManager;->setParticipantChangedListener(Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;)V

    .line 1453
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    check-cast v3, Lio/rong/imkit/plugin/location/IUserInfoProvider;

    invoke-virtual {v0, v3}, Lio/rong/imkit/plugin/location/LocationManager;->setUserInfoProvider(Lio/rong/imkit/plugin/location/IUserInfoProvider;)V

    .line 1454
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->unBindConversation()V

    .line 1455
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->destroyExtension()V

    return-void
.end method

.method private destroyExtension()V
    .locals 6

    .line 1467
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->getInputEditText()Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1468
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1469
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mDraft:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mDraft:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mDraft:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mDraft:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1470
    :cond_2
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    move-object v5, v2

    check-cast v5, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {v1, v3, v4, v0, v5}, Lio/rong/imlib/RongIMClient;->saveTextMessageDraft(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 1471
    new-instance v1, Lio/rong/imkit/model/Event$DraftEvent;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-direct {v1, v3, v4, v0}, Lio/rong/imkit/model/Event$DraftEvent;-><init>(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    .line 1472
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, v1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 1475
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->onDestroy()V

    .line 1476
    iput-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    return-void
.end method

.method private filterMessage(Ljava/util/List;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imkit/model/UIMessage;",
            ">;)",
            "Ljava/util/List<",
            "Lio/rong/imkit/model/UIMessage;",
            ">;"
        }
    .end annotation

    .line 2640
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_3

    .line 2641
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 2643
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 2644
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 2646
    :cond_0
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2647
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    .line 2648
    move-object v4, v0

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v5

    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v6, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v6}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v6

    if-eq v5, v6, :cond_0

    .line 2649
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    move-object p1, v0

    .line 2657
    :cond_3
    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method private getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V
    .locals 8

    .line 2447
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0, p4}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshStart(Lio/rong/imkit/widget/AutoRefreshListView$Mode;)V

    .line 2448
    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2449
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v1, v1, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    const-string p1, "RongConversationFragment"

    const-string p2, "Should not get local message in chatroom"

    .line 2450
    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 2452
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v0

    .line 2453
    :goto_0
    sget-object v1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    if-ne p4, v1, :cond_2

    sget-object p4, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->UP:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    goto :goto_1

    :cond_2
    sget-object p4, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->DOWN:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    .line 2454
    :goto_1
    new-instance v7, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p4

    move v4, p3

    move v5, p5

    move v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$46;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;III)V

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, v0

    move v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v7}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    :goto_2
    return-void
.end method

.method private getLastMentionedMessageId(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    .line 2661
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$49;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, p1, p2, v1}, Lio/rong/imlib/RongIMClient;->getUnreadMentionedMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method private getListViewChildAt(I)Landroid/view/View;
    .locals 3

    .line 2186
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result v0

    .line 2187
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v1

    .line 2188
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    add-int/2addr p1, v0

    sub-int/2addr p1, v1

    invoke-virtual {v2, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private getNameFromCache(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1901
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imkit/RongContext;->getUserInfoFromCache(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1902
    :cond_0
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private getPositionInAdapter(I)I
    .locals 1

    .line 2197
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result v0

    if-gtz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    sub-int/2addr p1, v0

    :goto_0
    return p1
.end method

.method private getPositionInListView(I)I
    .locals 1

    .line 2192
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result v0

    add-int/2addr p1, v0

    return p1
.end method

.method private getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V
    .locals 9

    .line 2571
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    sget-object v1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshStart(Lio/rong/imkit/widget/AutoRefreshListView$Mode;)V

    .line 2572
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2573
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v1, v1, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    const-string p1, "RongConversationFragment"

    const-string p2, "Should not get remote message in chatroom"

    .line 2574
    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 2576
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v0

    :goto_0
    move-wide v5, v0

    .line 2577
    new-instance v8, Lcom/yanhua/femv2/fragment/RongConversationFragment$48;

    invoke-direct {v8, p0, p3}, Lcom/yanhua/femv2/fragment/RongConversationFragment$48;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;I)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v7, p3

    invoke-virtual/range {v2 .. v8}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JILio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    :goto_1
    return-void
.end method

.method private handleAudioPlayEvent(Lio/rong/imkit/model/Event$PlayAudioEvent;)V
    .locals 6

    const-string v0, "RongConversationFragment"

    const-string v1, "PlayAudioEvent"

    .line 2274
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2275
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 2276
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    .line 2277
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    iget v3, p1, Lio/rong/imkit/model/Event$PlayAudioEvent;->messageId:I

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v2

    .line 2278
    iget-boolean p1, p1, Lio/rong/imkit/model/Event$PlayAudioEvent;->continuously:Z

    if-eqz p1, :cond_1

    if-ltz v2, :cond_1

    :cond_0
    if-gt v0, v1, :cond_1

    const/4 p1, 0x1

    add-int/2addr v2, p1

    add-int/lit8 v0, v0, 0x1

    .line 2282
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    if-eqz v3, :cond_0

    .line 2283
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    instance-of v4, v4, Lio/rong/message/VoiceMessage;

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v4

    sget-object v5, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message$ReceivedStatus;->isListened()Z

    move-result v4

    if-nez v4, :cond_0

    .line 2284
    iput-boolean p1, v3, Lio/rong/imkit/model/UIMessage;->continuePlayAudio:Z

    .line 2285
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v2, v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    return-void
.end method

.method private isActivityExist()Z
    .locals 1

    .line 1554
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private sendReadReceiptResponseIfNeeded(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;)V"
        }
    .end annotation

    .line 2683
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mReadRec:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2684
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2685
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 2687
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2688
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/Message;

    .line 2689
    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 2690
    invoke-virtual {v2}, Lio/rong/imlib/model/ReadReceiptInfo;->isReadReceiptMessage()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lio/rong/imlib/model/ReadReceiptInfo;->hasRespond()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2691
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2695
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 2696
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const/4 v3, 0x0

    check-cast v3, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual {p1, v1, v2, v0, v3}, Lio/rong/imlib/RongIMClient;->sendReadReceiptResponse(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/util/List;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    :cond_3
    return-void
.end method

.method private showLanguagePicker()V
    .locals 0

    return-void
.end method

.method private showNewMessage()V
    .locals 3

    .line 2202
    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 2203
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2204
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 2205
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2206
    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    const/16 v1, 0x63

    if-le v0, v1, :cond_0

    .line 2207
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    const-string v1, "99+"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 2209
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private showTransAndSend(Z)V
    .locals 1

    .line 2784
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTransAndSendLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 2785
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private startTimer(II)V
    .locals 3

    .line 2757
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2758
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    int-to-long v1, p2

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method private stopAudioThingsDependsOnVoipMode()V
    .locals 2

    .line 1459
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/manager/AudioPlayManager;->isInVOIPMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1460
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/AudioPlayManager;->stopPlay()V

    .line 1463
    :cond_0
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/AudioRecordManager;->destroyRecord()V

    return-void
.end method

.method private stopTimer(I)V
    .locals 1

    .line 2762
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 1839
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEditTextString:Ljava/lang/String;

    .line 1840
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEditTextString:Ljava/lang/String;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->showTransAndSend(Z)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public getCheckedMessages()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;"
        }
    .end annotation

    .line 738
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCheckedMessage()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 2766
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method

.method public getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            "Ljava/lang/String;",
            "II",
            "Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;",
            "Lio/rong/imkit/fragment/IHistoryDataResultCallback<",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;>;)V"
        }
    .end annotation

    .line 2394
    sget-object v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;->UP:Lcom/yanhua/femv2/fragment/RongConversationFragment$LoadMessageDirection;

    if-ne p5, v0, :cond_0

    .line 2395
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    new-instance v6, Lcom/yanhua/femv2/fragment/RongConversationFragment$44;

    invoke-direct {v6, p0, p6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$44;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Lio/rong/imlib/RongIMClient;->getHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_1

    .line 2414
    :cond_0
    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result p3

    const/16 p4, 0xa

    if-lez p3, :cond_1

    const/16 p4, 0x1e

    const/4 p3, 0x0

    const/4 v5, 0x0

    const/16 v6, 0x1e

    goto :goto_0

    :cond_1
    const/16 v5, 0xa

    const/16 v6, 0xa

    .line 2419
    :goto_0
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-wide v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    new-instance v7, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;

    invoke-direct {v7, p0, p6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$45;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v7}, Lio/rong/imlib/RongIMClient;->getHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JIILio/rong/imlib/RongIMClient$ResultCallback;)V

    :goto_1
    return-void
.end method

.method public getInputView()Landroid/view/View;
    .locals 1

    .line 2793
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->getInputEditText()Landroid/widget/EditText;

    move-result-object v0

    return-object v0
.end method

.method public getMessageAdapter()Lio/rong/imkit/widget/adapter/MessageListAdapter;
    .locals 1

    .line 2386
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    return-object v0
.end method

.method public getMoreClickActions()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lio/rong/imkit/actions/IClickActions;",
            ">;"
        }
    .end annotation

    .line 731
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 732
    new-instance v1, Lio/rong/imkit/DeleteClickActions;

    invoke-direct {v1}, Lio/rong/imkit/DeleteClickActions;-><init>()V

    .line 733
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;)V
    .locals 2

    .line 1211
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$28;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$28;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p2, p1, v0, v1}, Lio/rong/imkit/RongIM;->getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method public getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JILio/rong/imkit/fragment/IHistoryDataResultCallback;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            "Ljava/lang/String;",
            "JI",
            "Lio/rong/imkit/fragment/IHistoryDataResultCallback<",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;>;)V"
        }
    .end annotation

    .line 2552
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    new-instance v6, Lcom/yanhua/femv2/fragment/RongConversationFragment$47;

    invoke-direct {v6, p0, p6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$47;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move v5, p5

    invoke-virtual/range {v0 .. v6}, Lio/rong/imlib/RongIMClient;->getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JILio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 2770
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    return-object v0
.end method

.method public final getUserInfo(Ljava/lang/String;Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;)V
    .locals 1

    .line 684
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 686
    invoke-interface {p2, p1}, Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;->onGotUserInfo(Lio/rong/imlib/model/UserInfo;)V

    :cond_0
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 10

    .line 1531
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 1541
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isActivityExist()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz p1, :cond_1

    .line 1542
    new-instance v6, Lio/rong/message/InformationNotificationMessage;

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->adminTipWord:Ljava/lang/String;

    invoke-direct {v6, p1}, Lio/rong/message/InformationNotificationMessage;-><init>(Ljava/lang/String;)V

    .line 1543
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    move-object v9, v0

    check-cast v9, Lio/rong/imlib/RongIMClient$ResultCallback;

    move-object v4, v5

    invoke-virtual/range {v2 .. v9}, Lio/rong/imkit/RongIM;->insertMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;JLio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_1
    return v1

    .line 1533
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isActivityExist()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz p1, :cond_3

    .line 1534
    new-instance v6, Lio/rong/message/InformationNotificationMessage;

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipWord:Ljava/lang/String;

    invoke-direct {v6, p1}, Lio/rong/message/InformationNotificationMessage;-><init>(Ljava/lang/String;)V

    .line 1535
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    move-object v9, v0

    check-cast v9, Lio/rong/imlib/RongIMClient$ResultCallback;

    move-object v4, v5

    invoke-virtual/range {v2 .. v9}, Lio/rong/imkit/RongIM;->insertMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;JLio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_3
    return v1
.end method

.method public hideNotificationView(Landroid/view/View;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1251
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1253
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1254
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-nez p1, :cond_0

    .line 1255
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public inflateNotificationView(I)Landroid/view/View;
    .locals 3

    .line 1273
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected initFragment(Landroid/net/Uri;)V
    .locals 26

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    .line 762
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-wide/16 v2, 0x0

    const-string v4, "indexMessageTime"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    .line 763
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initFragment : "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ",this="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", time = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "RongConversationFragment"

    invoke-static {v4, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    .line 765
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 766
    invoke-static {v4}, Lio/rong/imlib/model/Conversation$ConversationType;->valueOf(Ljava/lang/String;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    iput-object v4, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    const-string v4, "targetId"

    .line 767
    invoke-virtual {v0, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    .line 769
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz v0, :cond_4

    const-string v5, "attachType"

    .line 771
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "contentType"

    .line 772
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "action"

    .line 773
    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "web_open_action_im"

    .line 774
    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "link"

    const-string v11, "goodsPic"

    const-string v12, "goodsLink"

    const-string v13, "goodsDesc"

    const-string v14, "goodsTitle"

    const-string v15, "goodsId"

    const-string v2, "1"

    if-eqz v9, :cond_2

    .line 775
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 777
    invoke-virtual {v0, v15}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 778
    invoke-virtual {v0, v14}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 779
    invoke-virtual {v0, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 780
    invoke-virtual {v0, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 781
    invoke-virtual {v0, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 782
    new-instance v11, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const-string v23, "0"

    move-object/from16 v16, v11

    move-object/from16 v22, v0

    invoke-direct/range {v16 .. v23}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 783
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v7

    sget-object v8, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v9, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    sget-object v10, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    new-instance v12, Lcom/yanhua/femv2/fragment/RongConversationFragment$16;

    invoke-direct {v12, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$16;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual/range {v7 .. v12}, Lio/rong/imkit/RongIM;->insertOutgoingMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/Message$SentStatus;Lio/rong/imlib/model/MessageContent;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto/16 :goto_0

    :cond_0
    const-string v2, "2"

    .line 793
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "buttonTip"

    const-string v7, "orderSn"

    const-string v8, "orderTitle"

    if-eqz v2, :cond_1

    .line 795
    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 796
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v2, "productPrice"

    .line 797
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v2, "totalPrice"

    .line 798
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v2, "expressPrice"

    .line 799
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 800
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    .line 801
    invoke-virtual {v0, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    .line 802
    new-instance v11, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const-string v25, "0"

    move-object/from16 v16, v11

    move-object/from16 v24, v0

    invoke-direct/range {v16 .. v25}, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 803
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v0, v2, v11}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    .line 804
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v7

    sget-object v8, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v9, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    sget-object v10, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    new-instance v12, Lcom/yanhua/femv2/fragment/RongConversationFragment$17;

    invoke-direct {v12, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$17;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual/range {v7 .. v12}, Lio/rong/imkit/RongIM;->insertOutgoingMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/Message$SentStatus;Lio/rong/imlib/model/MessageContent;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto/16 :goto_0

    :cond_1
    const-string v2, "3"

    .line 814
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 816
    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 817
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v2, "orderGoodsPic"

    .line 818
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v23

    const-string v2, "orderGoodsNum"

    .line 819
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v2, "orderStatus"

    .line 820
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 821
    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const-string v2, "orderId"

    .line 822
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 824
    new-instance v11, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;

    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    move-object/from16 v16, v11

    move-object/from16 v24, v0

    invoke-direct/range {v16 .. v24}, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 825
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v0, v2, v11}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    .line 827
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v7

    sget-object v8, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v9, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    sget-object v10, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    new-instance v12, Lcom/yanhua/femv2/fragment/RongConversationFragment$18;

    invoke-direct {v12, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$18;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual/range {v7 .. v12}, Lio/rong/imkit/RongIM;->insertOutgoingMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/Message$SentStatus;Lio/rong/imlib/model/MessageContent;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto/16 :goto_0

    :cond_2
    const-string v3, "web_open_action_share"

    .line 838
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 839
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "\u65f6\u95f4\u81ea\u5b9a\u4e49\u6d88\u606f1111"

    if-eqz v2, :cond_3

    .line 841
    invoke-virtual {v0, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "content"

    .line 842
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "title"

    .line 843
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 844
    new-instance v7, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;

    invoke-direct {v7, v2, v5, v0}, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 845
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v0, v2, v7}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 848
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    new-instance v5, Lcom/yanhua/femv2/fragment/RongConversationFragment$19;

    invoke-direct {v5, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$19;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v2, v0, v3, v4, v5}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    :cond_3
    const-string v2, "11"

    .line 872
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 875
    invoke-virtual {v0, v15}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 876
    invoke-virtual {v0, v14}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    .line 877
    invoke-virtual {v0, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    .line 878
    invoke-virtual {v0, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 879
    invoke-virtual {v0, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 880
    new-instance v0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const-string v23, "0"

    move-object/from16 v16, v0

    move-object/from16 v22, v2

    invoke-direct/range {v16 .. v23}, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 881
    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v2, v5, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 884
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    new-instance v5, Lcom/yanhua/femv2/fragment/RongConversationFragment$20;

    invoke-direct {v5, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$20;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v2, v0, v3, v4, v5}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    .line 916
    :cond_4
    :goto_0
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$21;

    invoke-direct {v0, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$21;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    .line 938
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lio/rong/imkit/RongExtension;->setConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 939
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v5, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;

    invoke-direct {v5, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$22;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, v2, v3, v5}, Lio/rong/imlib/RongIMClient;->getTextMessageDraft(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 962
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-static {v0, v2}, Lio/rong/imkit/model/ConversationInfo;->obtain(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imkit/model/ConversationInfo;

    move-result-object v0

    iput-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCurrentConversationInfo:Lio/rong/imkit/model/ConversationInfo;

    .line 963
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCurrentConversationInfo:Lio/rong/imkit/model/ConversationInfo;

    invoke-virtual {v0, v2}, Lio/rong/imkit/RongContext;->registerConversationInfo(Lio/rong/imkit/model/ConversationInfo;)V

    .line 964
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mMsgListView:Landroid/view/View;

    const v2, 0x7f090380

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    .line 965
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 966
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "customServiceInfo"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/model/CSCustomServiceInfo;

    iput-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomUserInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    .line 969
    :cond_5
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    iget-object v3, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v5, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v5}, Lio/rong/imkit/plugin/location/LocationManager;->bindConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 970
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0, v6}, Lio/rong/imkit/plugin/location/LocationManager;->setUserInfoProvider(Lio/rong/imkit/plugin/location/IUserInfoProvider;)V

    .line 971
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;

    invoke-direct {v2, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$23;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, v2}, Lio/rong/imkit/plugin/location/LocationManager;->setParticipantChangedListener(Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;)V

    .line 1050
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1051
    invoke-direct/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isActivityExist()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "createIfNotExist"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    .line 1052
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a0014

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    if-eqz v0, :cond_7

    .line 1054
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v3, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v4, Lcom/yanhua/femv2/fragment/RongConversationFragment$24;

    invoke-direct {v4, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$24;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, v3, v2, v4}, Lio/rong/imlib/RongIMClient;->joinChatRoom(Ljava/lang/String;ILio/rong/imlib/RongIMClient$OperationCallback;)V

    goto/16 :goto_3

    .line 1072
    :cond_7
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v3, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v4, Lcom/yanhua/femv2/fragment/RongConversationFragment$25;

    invoke-direct {v4, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$25;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, v3, v2, v4}, Lio/rong/imlib/RongIMClient;->joinExistChatRoom(Ljava/lang/String;ILio/rong/imlib/RongIMClient$OperationCallback;)V

    goto/16 :goto_3

    .line 1090
    :cond_8
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v2, :cond_b

    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v2, :cond_b

    .line 1091
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1092
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onStartCustomService(Ljava/lang/String;)V

    goto :goto_3

    .line 1093
    :cond_9
    iget-boolean v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEnableMention:Z

    if-eqz v0, :cond_d

    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1094
    :cond_a
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object v0

    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    iget-object v4, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v4}, Lio/rong/imkit/RongExtension;->getInputEditText()Landroid/widget/EditText;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Lio/rong/imkit/mention/RongMentionManager;->createInstance(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Landroid/widget/EditText;)V

    goto :goto_3

    .line 1097
    :cond_b
    new-instance v0, Lio/rong/message/PublicServiceCommandMessage;

    invoke-direct {v0}, Lio/rong/message/PublicServiceCommandMessage;-><init>()V

    .line 1098
    sget-object v2, Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;->Entry:Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;

    invoke-virtual {v2}, Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/rong/message/PublicServiceCommandMessage;->setCommand(Ljava/lang/String;)V

    .line 1099
    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    iget-object v3, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v2, v3, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 1100
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    check-cast v4, Ljava/lang/String;

    new-instance v3, Lcom/yanhua/femv2/fragment/RongConversationFragment$26;

    invoke-direct {v3, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$26;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v2, v0, v4, v4, v3}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    .line 1111
    iget-object v0, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v2, :cond_c

    .line 1112
    sget-object v0, Lio/rong/imlib/model/Conversation$PublicServiceType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$PublicServiceType;

    goto :goto_2

    .line 1114
    :cond_c
    sget-object v0, Lio/rong/imlib/model/Conversation$PublicServiceType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$PublicServiceType;

    .line 1117
    :goto_2
    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v6, v0, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;)V

    .line 1121
    :cond_d
    :goto_3
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v4, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;

    invoke-direct {v4, v6}, Lcom/yanhua/femv2/fragment/RongConversationFragment$27;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, v2, v3, v4}, Lio/rong/imlib/RongIMClient;->getConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 1201
    iget-wide v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_e

    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->END:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    goto :goto_4

    :cond_e
    sget-object v0, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    :goto_4
    move-object v7, v0

    .line 1202
    iget-wide v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    cmp-long v0, v2, v4

    if-lez v0, :cond_f

    const/4 v5, 0x1

    goto :goto_5

    :cond_f
    const/4 v0, 0x3

    const/4 v5, 0x3

    .line 1203
    :goto_5
    iget-object v1, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, v6, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const/16 v3, 0x1e

    move-object/from16 v0, p0

    move-object v4, v7

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    .line 1204
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, v6}, Lio/rong/eventbus/EventBus;->isRegistered(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 1205
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, v6}, Lio/rong/eventbus/EventBus;->register(Ljava/lang/Object;)V

    :cond_10
    return-void
.end method

.method public isLocationSharing()Z
    .locals 1

    .line 1504
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->isSharing()Z

    move-result v0

    return v0
.end method

.method protected messageSelectedCountDidExceed()V
    .locals 3

    .line 749
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f100310

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    .line 750
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 1891
    invoke-super {p0, p1, p2, p3}, Lio/rong/imkit/fragment/UriFragment;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x66

    if-ne p1, v0, :cond_0

    .line 1893
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    goto :goto_0

    .line 1895
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0, p1, p2, p3}, Lio/rong/imkit/RongExtension;->onActivityPluginResult(IILandroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method public onBackPressed()Z
    .locals 4

    .line 1516
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->isExtensionExpanded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1517
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->collapseExtension()V

    return v1

    .line 1519
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v3, :cond_1

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v3, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v3}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1520
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->robotType:Z

    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->csEvaluate:Z

    const-string v3, ""

    invoke-virtual {p0, v2, v3, v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onCustomServiceEvaluation(ZLjava/lang/String;ZZ)Z

    move-result v0

    return v0

    .line 1521
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->isMoreActionShown()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1522
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->resetMoreActionState()V

    return v1

    :cond_2
    return v2
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 342
    invoke-super {p0, p1}, Lio/rong/imkit/fragment/UriFragment;->onCreate(Landroid/os/Bundle;)V

    .line 343
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSavedInstanceState:Landroid/os/Bundle;

    if-eqz p1, :cond_0

    const-string v0, "newMessageCount"

    .line 345
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    const-string v0, "listState"

    .line 346
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListViewState:Landroid/os/Parcelable;

    :cond_0
    const-string p1, "RongConversationFragment"

    const-string v0, "onCreate"

    .line 349
    invoke-static {p1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    invoke-static {}, Lio/rong/imkit/manager/InternalModuleManager;->getInstance()Lio/rong/imkit/manager/InternalModuleManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/InternalModuleManager;->onLoaded()V

    .line 353
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050009

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEnableMention:Z
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "rc_enable_mentioned_message not found in rc_config.xml"

    .line 355
    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 359
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05000f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mReadRec:Z

    .line 360
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05000b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSyncReadStatus:Z
    :try_end_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    const-string v1, "rc_read_receipt not found in rc_config.xml"

    .line 362
    invoke-static {p1, v1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    invoke-virtual {v0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    .line 366
    :goto_1
    new-instance p1, Lio/rong/imkit/RongKitReceiver;

    invoke-direct {p1}, Lio/rong/imkit/RongKitReceiver;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mKitReceiver:Lio/rong/imkit/RongKitReceiver;

    .line 367
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "android.intent.action.PHONE_STATE"

    .line 368
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.NEW_OUTGOING_CALL"

    .line 369
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 372
    :try_start_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mKitReceiver:Lio/rong/imkit/RongKitReceiver;

    invoke-virtual {v0, v1, p1}, Landroid/support/v4/app/FragmentActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    .line 374
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 377
    :goto_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f030030

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLangOptions:[Ljava/lang/String;

    .line 378
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const/4 v0, -0x1

    const-string v1, "trans_send_last_des_index_key"

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastDesIndex:I

    .line 380
    iget p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastDesIndex:I

    if-ne v0, p1, :cond_2

    .line 382
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result p1

    const/4 v0, 0x1

    if-ne v0, p1, :cond_1

    goto :goto_3

    :cond_1
    const/4 v0, 0x0

    :goto_3
    iput v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastDesIndex:I

    :cond_2
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const p3, 0x7f0c011f

    const/4 v0, 0x0

    .line 388
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0904b9

    .line 389
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTransAndSendLayout:Landroid/widget/LinearLayout;

    const p2, 0x7f0904b8

    .line 390
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTransAndSendView:Landroid/view/View;

    const p2, 0x7f090214

    .line 391
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLangOptionView:Landroid/widget/TextView;

    .line 393
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLangOptionView:Landroid/widget/TextView;

    if-eqz p2, :cond_0

    .line 394
    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLangOptions:[Ljava/lang/String;

    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastDesIndex:I

    array-length v1, p3

    rem-int/2addr v0, v1

    aget-object p3, p3, v0

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 395
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLangOptionView:Landroid/widget/TextView;

    new-instance p3, Lcom/yanhua/femv2/fragment/RongConversationFragment$3;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$3;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 403
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTransAndSendView:Landroid/view/View;

    if-eqz p2, :cond_1

    .line 404
    new-instance p3, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$4;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 464
    :cond_1
    new-instance p2, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p3

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$6;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$6;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-direct {p2, p3, v0}, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;-><init>(Landroid/content/Context;Lcom/bigkoo/pickerview/listener/OnOptionsSelectListener;)V

    const p3, 0x7f0c00f0

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$5;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$5;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    .line 475
    invoke-virtual {p2, p3, v0}, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;->setLayoutRes(ILcom/bigkoo/pickerview/listener/CustomListener;)Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;

    move-result-object p2

    const/4 p3, 0x1

    .line 496
    invoke-virtual {p2, p3}, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;->isDialog(Z)Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;

    move-result-object p2

    .line 497
    invoke-virtual {p2}, Lcom/bigkoo/pickerview/builder/OptionsPickerBuilder;->build()Lcom/bigkoo/pickerview/view/OptionsPickerView;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

    .line 498
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLangOptions:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->setPicker(Ljava/util/List;)V

    .line 499
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLanguageOptions:Lcom/bigkoo/pickerview/view/OptionsPickerView;

    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastDesIndex:I

    invoke-virtual {p2, v0}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->setSelectOptions(I)V

    const p2, 0x7f090348

    .line 502
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/RongExtension;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    .line 503
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {p2, p0}, Lio/rong/imkit/RongExtension;->setFragment(Landroid/support/v4/app/Fragment;)V

    .line 507
    :try_start_0
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    const v0, 0x7f09030f

    invoke-virtual {p2, v0}, Lio/rong/imkit/RongExtension;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$7;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 520
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/high16 p2, 0x428c0000    # 70.0f

    .line 523
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float v0, v0, p2

    iput v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mOffsetLimit:F

    const p2, 0x7f090366

    .line 524
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mMsgListView:Landroid/view/View;

    .line 525
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mMsgListView:Landroid/view/View;

    const v0, 0x7f090369

    invoke-virtual {p0, p2, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/widget/AutoRefreshListView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    .line 526
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->requestDisallowInterceptTouchEvent(Z)V

    .line 527
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    sget-object p3, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->BOTH:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->setMode(Lio/rong/imkit/widget/AutoRefreshListView$Mode;)V

    .line 528
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onResolveAdapter(Landroid/content/Context;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    .line 529
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 530
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    new-instance p3, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$8;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->setOnRefreshListener(Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;)V

    .line 551
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    new-instance p3, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$9;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 570
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/RongContext;->getNewMessageState()Z

    move-result p2

    if-eqz p2, :cond_2

    const p2, 0x7f09037f

    .line 571
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    const p2, 0x7f09037e

    .line 572
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    .line 573
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    new-instance p3, Lcom/yanhua/femv2/fragment/RongConversationFragment$10;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$10;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 583
    :cond_2
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/RongContext;->getUnreadMessageState()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 584
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mMsgListView:Landroid/view/View;

    const p3, 0x7f0903b5

    invoke-virtual {p0, p2, p3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUnreadMsgLayout:Landroid/widget/LinearLayout;

    .line 585
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mMsgListView:Landroid/view/View;

    const p3, 0x7f0903b2

    invoke-virtual {p0, p2, p3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUnreadMsgCountTv:Landroid/widget/TextView;

    .line 588
    :cond_3
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p2, p0}, Lio/rong/imkit/widget/AutoRefreshListView;->addOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 589
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    new-instance p3, Lcom/yanhua/femv2/fragment/RongConversationFragment$11;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$11;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setOnItemHandlerListener(Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;)V

    .line 609
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->showNewMessage()V

    .line 610
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/fragment/RongConversationFragment$12;

    invoke-direct {p3, p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$12;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-object p1
.end method

.method public onCustomServiceEvaluation(ZLjava/lang/String;ZZ)Z
    .locals 6

    .line 1614
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isActivityExist()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    if-eqz p4, :cond_5

    .line 1616
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/16 p4, 0x3c

    .line 1620
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f0a0015

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p4
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1622
    invoke-virtual {v0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    .line 1625
    :goto_0
    iget-wide v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->csEnterTime:J

    sub-long/2addr v2, v4

    mul-int/lit16 p4, p4, 0x3e8

    int-to-long v4, p4

    cmp-long p4, v2, v4

    if-gez p4, :cond_2

    if-nez p1, :cond_2

    .line 1626
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/support/v4/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_0

    .line 1627
    invoke-virtual {p1}, Landroid/view/inputmethod/InputMethodManager;->isActive()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 1628
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    const/4 p3, 0x2

    invoke-virtual {p1, p2, p3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1631
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    .line 1632
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryCount()I

    move-result p2

    if-lez p2, :cond_1

    .line 1633
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    goto :goto_1

    .line 1635
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :goto_1
    const/4 p1, 0x0

    return p1

    .line 1641
    :cond_2
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p4

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-direct {p1, p4, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 1642
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p1, p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->setClickListener(Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;)V

    .line 1643
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    new-instance p4, Lcom/yanhua/femv2/fragment/RongConversationFragment$37;

    invoke-direct {p4, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$37;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p1, p4}, Lio/rong/imkit/widget/CSEvaluateDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 1651
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz p1, :cond_3

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->evaluateType:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    sget-object p4, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->EVA_UNIFIED:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    invoke-virtual {p1, p4}, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1652
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget-boolean p2, p2, Lio/rong/imlib/CustomServiceConfig;->isReportResolveStatus:Z

    invoke-virtual {p1, p2}, Lio/rong/imkit/widget/CSEvaluateDialog;->showStarMessage(Z)V

    goto :goto_2

    :cond_3
    if-eqz p3, :cond_4

    .line 1654
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p1, v1}, Lio/rong/imkit/widget/CSEvaluateDialog;->showRobot(Z)V

    goto :goto_2

    .line 1656
    :cond_4
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onShowStarAndTabletDialog(Ljava/lang/String;)V

    goto :goto_2

    .line 1659
    :cond_5
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    .line 1660
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryCount()I

    move-result p2

    if-lez p2, :cond_6

    .line 1661
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    goto :goto_2

    .line 1663
    :cond_6
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_7
    :goto_2
    return v1
.end method

.method public onCustomServiceWarning(Ljava/lang/String;ZZ)V
    .locals 3

    .line 1581
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isActivityExist()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "RongConversationFragment"

    const-string p2, "Activity has finished"

    .line 1582
    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1584
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1585
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1586
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1587
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1588
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x7f0c0105

    .line 1589
    invoke-virtual {v1, v2}, Landroid/view/Window;->setContentView(I)V

    const v2, 0x7f09032a

    .line 1590
    invoke-virtual {v1, v2}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1591
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090317

    .line 1592
    invoke-virtual {v1, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;

    invoke-direct {v1, p0, v0, p2, p3}, Lcom/yanhua/femv2/fragment/RongConversationFragment$36;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Landroid/app/AlertDialog;ZZ)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 3

    .line 1480
    invoke-static {}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->getInstance()Lio/rong/imkit/RongMessageItemLongClickActionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->clickAction:Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->removeMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)V

    .line 1481
    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getmLastCustomMsgId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x1

    new-array v1, v1, [I

    const/4 v2, 0x0

    aput v0, v1, v2

    .line 1485
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/fragment/RongConversationFragment$33;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$33;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/RongIM;->deleteMessages([ILio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 1496
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->finishing:Z

    if-nez v0, :cond_1

    .line 1497
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->destroy()V

    .line 1500
    :cond_1
    invoke-super {p0}, Lio/rong/imkit/fragment/UriFragment;->onDestroy()V

    return-void
.end method

.method public onEditTextClick(Landroid/widget/EditText;)V
    .locals 1

    const-string p1, "RCFragment"

    const-string v0, "EditTextClick"

    .line 1727
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1728
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEditTextString:Ljava/lang/String;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->showTransAndSend(Z)V

    return-void
.end method

.method public onEmoticonToggleClick(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    return-void
.end method

.method public final onEvaluateCanceled()V
    .locals 2

    .line 2745
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-eqz v0, :cond_0

    .line 2746
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    const/4 v0, 0x0

    .line 2747
    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 2750
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2751
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_1
    return-void
.end method

.method public final onEvaluateSubmit()V
    .locals 2

    .line 2733
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-eqz v0, :cond_0

    .line 2734
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    const/4 v0, 0x0

    .line 2735
    iput-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 2738
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2739
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_1
    return-void
.end method

.method public onEventBackgroundThread(Lio/rong/imkit/model/Event$PlayAudioEvent;)V
    .locals 2

    .line 2266
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$43;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$43;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/model/Event$PlayAudioEvent;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConnectEvent;)V
    .locals 10

    .line 2313
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ConnectEvent : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConnectEvent;->getConnectStatus()Z

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RongConversationFragment"

    invoke-static {v0, p1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2314
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result p1

    if-nez p1, :cond_2

    .line 2315
    iget-wide v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->END:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    goto :goto_0

    :cond_0
    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    :goto_0
    move-object v8, p1

    .line 2316
    iget-wide v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    const/4 p1, 0x1

    const/4 v9, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x3

    const/4 v9, 0x3

    .line 2317
    :goto_1
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const/16 v7, 0x1e

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$FileMessageEvent;)V
    .locals 4

    .line 2140
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 2141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FileMessageEvent message : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RongConversationFragment"

    invoke-static {v2, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2142
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v1

    instance-of v1, v1, Lio/rong/message/MediaMessageContent;

    if-eqz v1, :cond_1

    .line 2143
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v1

    if-ltz v1, :cond_1

    .line 2145
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    .line 2146
    invoke-virtual {v2, v0}, Lio/rong/imkit/model/UIMessage;->setMessage(Lio/rong/imlib/model/Message;)V

    .line 2147
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getProgress()I

    move-result v3

    invoke-virtual {v2, v3}, Lio/rong/imkit/model/UIMessage;->setProgress(I)V

    .line 2148
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    instance-of v2, v2, Lio/rong/message/FileMessage;

    if-eqz v2, :cond_0

    .line 2149
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    check-cast v2, Lio/rong/message/FileMessage;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getProgress()I

    move-result p1

    iput p1, v2, Lio/rong/message/FileMessage;->progress:I

    .line 2152
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {p1, v0}, Lio/rong/imkit/model/UIMessage;->setMessage(Lio/rong/imlib/model/Message;)V

    :cond_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessageDeleteEvent;)V
    .locals 3

    const-string v0, "RongConversationFragment"

    const-string v1, "MessageDeleteEvent"

    .line 1969
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1970
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageDeleteEvent;->getMessageIds()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1971
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageDeleteEvent;->getMessageIds()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1973
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1974
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    .line 1975
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v0

    if-ltz v0, :cond_0

    .line 1977
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->remove(I)V

    goto :goto_0

    .line 1981
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessageRecallEvent;)V
    .locals 4

    const-string v0, "RongConversationFragment"

    const-string v1, "MessageRecallEvent"

    .line 2004
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2005
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageRecallEvent;->isRecallSuccess()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2006
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageRecallEvent;->getRecallNotificationMessage()Lio/rong/message/RecallNotificationMessage;

    move-result-object v0

    .line 2007
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageRecallEvent;->getMessageId()I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_3

    .line 2009
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    .line 2010
    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    instance-of v2, v2, Lio/rong/message/VoiceMessage;

    if-eqz v2, :cond_0

    .line 2011
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/manager/AudioPlayManager;->stopPlay()V

    .line 2014
    :cond_0
    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    instance-of v2, v2, Lio/rong/message/FileMessage;

    if-eqz v2, :cond_1

    .line 2015
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    const/4 v3, 0x0

    check-cast v3, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual {v2, v1, v3}, Lio/rong/imkit/RongIM;->cancelDownloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 2018
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1, v0}, Lio/rong/imkit/model/UIMessage;->setContent(Lio/rong/imlib/model/MessageContent;)V

    .line 2019
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 2020
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    .line 2021
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPositionInListView(I)I

    move-result v2

    if-lt v2, v0, :cond_3

    if-gt v2, v1, :cond_3

    .line 2023
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0, p1, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_0

    .line 2027
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f100394

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_0
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessagesClearEvent;)V
    .locals 2

    const-string v0, "RongConversationFragment"

    const-string v1, "MessagesClearEvent"

    .line 1995
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1996
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessagesClearEvent;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessagesClearEvent;->getType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1997
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->clear()V

    .line 1998
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$OnMessageSendErrorEvent;)V
    .locals 0

    .line 2217
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnMessageSendErrorEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onEventMainThread(Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$OnReceiveMessageEvent;)V
    .locals 10

    .line 2221
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 2222
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OnReceiveMessageEvent, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RongConversationFragment"

    invoke-static {v2, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2223
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    .line 2224
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v3

    .line 2225
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v4, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->shouldUpdateMessage(Lio/rong/imlib/model/Message;I)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2226
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    sget-object v4, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1, v4}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v1

    sget-object v4, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1, v4}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v1

    sget-object v4, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v1, v4}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2227
    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mReadRec:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getUId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2228
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v6

    invoke-virtual {v1, v4, v5, v6, v7}, Lio/rong/imlib/RongIMClient;->sendReadReceiptMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;J)V

    .line 2231
    :cond_0
    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mReadRec:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSyncReadStatus:Z

    if-eqz v1, :cond_1

    .line 2232
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v4

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v5

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v7

    move-object v9, v3

    check-cast v9, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual/range {v4 .. v9}, Lio/rong/imlib/RongIMClient;->syncConversationReadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JLio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 2236
    :cond_1
    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSyncReadStatus:Z

    if-eqz v1, :cond_2

    .line 2237
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mSyncReadStatusMsgTime:J

    .line 2240
    :cond_2
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    const/4 v4, 0x1

    if-lez v1, :cond_4

    .line 2241
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lio/rong/common/SystemUtils;->isInBackground(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 2242
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message$ReceivedStatus;->setRead()V

    .line 2243
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v5

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v6

    check-cast v3, Lio/rong/imlib/RongIMClient$ResultCallback;

    invoke-virtual {v1, v5, v6, v3}, Lio/rong/imlib/RongIMClient;->setMessageReceivedStatus(ILio/rong/imlib/model/Message$ReceivedStatus;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 2244
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v1

    sget-object v3, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v1, v3}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2245
    invoke-static {}, Lio/rong/imkit/manager/UnReadMessageManager;->getInstance()Lio/rong/imkit/manager/UnReadMessageManager;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/manager/UnReadMessageManager;->onMessageReceivedStatusChanged()V

    .line 2249
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->robotType:Z

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v1, :cond_4

    iget v1, v1, Lio/rong/imlib/CustomServiceConfig;->adminTipTime:I

    if-lez v1, :cond_4

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget-object v1, v1, Lio/rong/imlib/CustomServiceConfig;->adminTipWord:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 2250
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget v1, v1, Lio/rong/imlib/CustomServiceConfig;->adminTipTime:I

    mul-int/lit8 v1, v1, 0x3c

    mul-int/lit16 v1, v1, 0x3e8

    invoke-direct {p0, v4, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->startTimer(II)V

    .line 2254
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mList.getCount(): "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v3}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " getLastVisiblePosition:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v3}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2255
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v2

    sub-int/2addr v1, v2

    const/4 v2, 0x2

    if-le v1, v2, :cond_5

    sget-object v1, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v2

    if-eq v1, v2, :cond_5

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v1, v2, :cond_5

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v1, v2, :cond_5

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v1, v2, :cond_5

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v1, :cond_5

    .line 2256
    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    add-int/2addr v0, v4

    iput v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    .line 2257
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->showNewMessage()V

    .line 2260
    :cond_5
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->onEventMainThread(Lio/rong/imlib/model/Message;)V

    :cond_6
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;)V
    .locals 6

    .line 2294
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    if-eqz v0, :cond_1

    .line 2295
    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 2297
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    :goto_0
    if-gt v0, v1, :cond_1

    .line 2298
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPositionInAdapter(I)I

    move-result v2

    .line 2299
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    .line 2300
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v4

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 2301
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;->getProgress()I

    move-result p1

    invoke-virtual {v3, p1}, Lio/rong/imkit/model/UIMessage;->setProgress(I)V

    .line 2302
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isResumed()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2303
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v2, v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$PublicServiceFollowableEvent;)V
    .locals 2

    const-string v0, "RongConversationFragment"

    const-string v1, "PublicServiceFollowableEvent"

    .line 1987
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 1988
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$PublicServiceFollowableEvent;->isFollow()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1989
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ReadReceiptEvent;)V
    .locals 6

    const-string v0, "RongConversationFragment"

    const-string v1, "ReadReceiptEvent"

    .line 2364
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2365
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2366
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    check-cast p1, Lio/rong/message/ReadReceiptMessage;

    .line 2367
    invoke-virtual {p1}, Lio/rong/message/ReadReceiptMessage;->getLastMessageSendTime()J

    move-result-wide v0

    .line 2369
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_1

    .line 2370
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    .line 2371
    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v3, v4}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v3, v4, :cond_0

    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v3

    cmp-long v5, v0, v3

    if-ltz v5, :cond_0

    .line 2372
    sget-object v3, Lio/rong/imlib/model/Message$SentStatus;->READ:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v2, v3}, Lio/rong/imkit/model/UIMessage;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 2373
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v2

    .line 2374
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v3}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v3

    .line 2375
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPositionInListView(I)I

    move-result v4

    if-lt v4, v2, :cond_0

    if-gt v4, v3, :cond_0

    .line 2377
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2, p1, v3, v4}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;)V
    .locals 5

    const-string v0, "RongConversationFragment"

    const-string v1, "ReadReceiptRequestEvent"

    .line 1906
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1907
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1908
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1909
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getUId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getMessageUId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1910
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    .line 1911
    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v3

    if-nez v3, :cond_1

    .line 1913
    new-instance v3, Lio/rong/imlib/model/ReadReceiptInfo;

    invoke-direct {v3}, Lio/rong/imlib/model/ReadReceiptInfo;-><init>()V

    .line 1914
    invoke-virtual {v2, v3}, Lio/rong/imkit/model/UIMessage;->setReadReceiptInfo(Lio/rong/imlib/model/ReadReceiptInfo;)V

    .line 1917
    :cond_1
    invoke-virtual {v3}, Lio/rong/imlib/model/ReadReceiptInfo;->isReadReceiptMessage()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Lio/rong/imlib/model/ReadReceiptInfo;->hasRespond()Z

    move-result v4

    if-eqz v4, :cond_2

    return-void

    :cond_2
    const/4 v4, 0x1

    .line 1921
    invoke-virtual {v3, v4}, Lio/rong/imlib/model/ReadReceiptInfo;->setIsReadReceiptMessage(Z)V

    .line 1922
    invoke-virtual {v3, v0}, Lio/rong/imlib/model/ReadReceiptInfo;->setHasRespond(Z)V

    .line 1923
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1924
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1925
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getTargetId()Ljava/lang/String;

    move-result-object p1

    new-instance v4, Lcom/yanhua/femv2/fragment/RongConversationFragment$40;

    invoke-direct {v4, p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment$40;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/model/UIMessage;)V

    invoke-virtual {v1, v3, p1, v0, v4}, Lio/rong/imlib/RongIMClient;->sendReadReceiptResponse(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/util/List;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;)V
    .locals 4

    const-string v0, "RongConversationFragment"

    const-string v1, "ReadReceiptResponseEvent"

    .line 1942
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1943
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 1944
    :goto_0
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 1945
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getUId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;->getMessageUId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1946
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    .line 1947
    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v2

    if-nez v2, :cond_1

    .line 1949
    new-instance v2, Lio/rong/imlib/model/ReadReceiptInfo;

    invoke-direct {v2}, Lio/rong/imlib/model/ReadReceiptInfo;-><init>()V

    const/4 v3, 0x1

    .line 1950
    invoke-virtual {v2, v3}, Lio/rong/imlib/model/ReadReceiptInfo;->setIsReadReceiptMessage(Z)V

    .line 1951
    invoke-virtual {v1, v2}, Lio/rong/imkit/model/UIMessage;->setReadReceiptInfo(Lio/rong/imlib/model/ReadReceiptInfo;)V

    .line 1954
    :cond_1
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;->getResponseUserIdList()Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {v2, p1}, Lio/rong/imlib/model/ReadReceiptInfo;->setRespondUserIdList(Ljava/util/HashMap;)V

    .line 1955
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result p1

    .line 1956
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    .line 1957
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPositionInListView(I)I

    move-result v2

    if-lt v2, p1, :cond_3

    if-gt v2, v1, :cond_3

    .line 1959
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;)V
    .locals 7

    const-string v0, "RongConversationFragment"

    const-string v1, "RemoteMessageRecallEvent"

    .line 2033
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2034
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->getMessageId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v0

    .line 2035
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v1

    .line 2036
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v2

    if-ltz v0, :cond_2

    .line 2038
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [I

    const/4 v5, 0x0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->getMessageId()I

    move-result v6

    aput v6, v4, v5

    invoke-virtual {v3, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->deleteFastTrans([I)I

    .line 2039
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    .line 2040
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    instance-of v4, v4, Lio/rong/message/VoiceMessage;

    if-eqz v4, :cond_0

    .line 2041
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imkit/manager/AudioPlayManager;->stopPlay()V

    .line 2044
    :cond_0
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    instance-of v4, v4, Lio/rong/message/FileMessage;

    if-eqz v4, :cond_1

    .line 2045
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v4

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v5

    const/4 v6, 0x0

    check-cast v6, Lio/rong/imlib/RongIMClient$OperationCallback;

    invoke-virtual {v4, v5, v6}, Lio/rong/imkit/RongIM;->cancelDownloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 2048
    :cond_1
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->getRecallNotificationMessage()Lio/rong/message/RecallNotificationMessage;

    move-result-object p1

    invoke-virtual {v3, p1}, Lio/rong/imkit/model/UIMessage;->setContent(Lio/rong/imlib/model/MessageContent;)V

    .line 2049
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPositionInListView(I)I

    move-result p1

    if-lt p1, v1, :cond_2

    if-gt p1, v2, :cond_2

    .line 2051
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/GroupUserInfo;)V
    .locals 7

    .line 2159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GroupUserInfoEvent "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getGroupId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RongConversationFragment"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2160
    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getGroupId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2161
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    .line 2162
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v1

    .line 2163
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    .line 2166
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v4, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIMessage;

    .line 2167
    invoke-virtual {v4}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getUserId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x1

    .line 2168
    invoke-virtual {v4, v5}, Lio/rong/imkit/model/UIMessage;->setNickName(Z)V

    .line 2169
    invoke-virtual {v4}, Lio/rong/imkit/model/UIMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 2171
    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lio/rong/imlib/model/UserInfo;->setName(Ljava/lang/String;)V

    .line 2172
    invoke-virtual {v4, v5}, Lio/rong/imkit/model/UIMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 2175
    :cond_0
    invoke-direct {p0, v3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPositionInListView(I)I

    move-result v4

    if-lt v4, v1, :cond_1

    if-gt v4, v2, :cond_1

    .line 2177
    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v3}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v5

    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v4, v3, v5, v6}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/Message;)V
    .locals 5

    .line 2064
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Event message : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getObjectName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RongConversationFragment"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2065
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    if-lez v0, :cond_6

    .line 2066
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v0

    if-ltz v0, :cond_0

    .line 2068
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1, p1}, Lio/rong/imkit/model/UIMessage;->setMessage(Lio/rong/imlib/model/Message;)V

    .line 2069
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1, v0, v2, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_0

    .line 2071
    :cond_0
    invoke-static {p1}, Lio/rong/imkit/model/UIMessage;->obtain(Lio/rong/imlib/model/Message;)Lio/rong/imkit/model/UIMessage;

    move-result-object v0

    .line 2072
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v1

    instance-of v1, v1, Lio/rong/message/CSPullLeaveMessage;

    if-eqz v1, :cond_1

    .line 2073
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    invoke-virtual {v0, v1}, Lio/rong/imkit/model/UIMessage;->setCsConfig(Lio/rong/imlib/CustomServiceConfig;)V

    .line 2075
    :cond_1
    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v1

    .line 2076
    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne v3, v4, :cond_2

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$SentStatus;->SENDING:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v3, v4, :cond_2

    .line 2077
    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v1

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v3

    invoke-virtual {v3}, Lio/rong/imlib/RongIMClient;->getDeltaTime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 2078
    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/model/UIMessage;->setSentTime(J)V

    .line 2080
    :cond_2
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getPositionBySendTime(J)I

    move-result v1

    .line 2081
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->add(Ljava/lang/Object;I)V

    .line 2082
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 2085
    :goto_0
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lio/rong/imlib/MessageTag;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/MessageTag;

    if-nez v0, :cond_3

    return-void

    .line 2088
    :cond_3
    invoke-interface {v0}, Lio/rong/imlib/MessageTag;->value()Ljava/lang/String;

    .line 2089
    iget v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    const/4 v2, 0x0

    if-gtz v1, :cond_5

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lio/rong/imlib/MessageTag;->flag()I

    move-result v1

    const/4 v3, 0x3

    if-ne v1, v3, :cond_5

    .line 2091
    invoke-interface {v0}, Lio/rong/imlib/MessageTag;->value()Ljava/lang/String;

    move-result-object v0

    const-string v1, "app:transTextMsg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 2094
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setTranscriptMode(I)V

    .line 2095
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$41;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$41;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 2105
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$42;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imlib/model/Message;)V

    const-wide/16 v3, 0x12c

    invoke-virtual {v0, v1, v3, v4}, Lio/rong/imkit/widget/AutoRefreshListView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2129
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0, v2}, Lio/rong/imkit/widget/AutoRefreshListView;->setTranscriptMode(I)V

    .line 2132
    :cond_5
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object p1

    sget-object v0, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne p1, v0, :cond_6

    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->robotType:Z

    if-nez p1, :cond_6

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz p1, :cond_6

    iget p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipTime:I

    if-lez p1, :cond_6

    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipWord:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_6

    .line 2133
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipTime:I

    mul-int/lit8 p1, p1, 0x3c

    mul-int/lit16 p1, p1, 0x3e8

    invoke-direct {p0, v2, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->startTimer(II)V

    :cond_6
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/PublicServiceProfile;)V
    .locals 6

    const-string v0, "RongConversationFragment"

    const-string v1, "publicServiceProfile"

    .line 2346
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_3

    .line 2347
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getTargetId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2348
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 2350
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    :goto_0
    if-gt v0, v1, :cond_2

    .line 2351
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPositionInAdapter(I)I

    move-result v2

    .line 2352
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    if-eqz v3, :cond_1

    .line 2353
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2354
    :cond_0
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v3, v2, v4, v5}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2358
    :cond_2
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->updatePublicServiceMenu(Lio/rong/imlib/model/PublicServiceProfile;)V

    :cond_3
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/UserInfo;)V
    .locals 6

    .line 2323
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "userInfo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RongConversationFragment"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2324
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 2325
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    const/4 v2, 0x0

    .line 2327
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 2328
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    .line 2329
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->isNickName()Z

    move-result v4

    if-nez v4, :cond_1

    .line 2330
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 2331
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v4

    invoke-virtual {v3, v4}, Lio/rong/imkit/model/UIMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    goto :goto_1

    .line 2333
    :cond_0
    invoke-virtual {v3, p1}, Lio/rong/imkit/model/UIMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 2336
    :goto_1
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getPositionInListView(I)I

    move-result v3

    if-lt v3, v0, :cond_1

    if-gt v3, v1, :cond_1

    .line 2338
    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v3, v2, v4, v5}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public onExtensionCollapsed()V
    .locals 0

    return-void
.end method

.method public onExtensionExpanded(I)V
    .locals 10

    const-string p1, "RCFragment"

    const-string v0, "onExtensionExpanded"

    .line 2706
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2707
    iget-wide v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    .line 2708
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->clear()V

    .line 2709
    iput-wide v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->indexMessageTime:J

    .line 2710
    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v6, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const/16 v7, 0x1e

    sget-object v8, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 v9, 0x1

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    goto :goto_0

    .line 2712
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 2713
    iget p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    if-lez p1, :cond_1

    const/4 p1, 0x0

    .line 2714
    iput p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    .line 2715
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2716
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onImageResult(Ljava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;Z)V"
        }
    .end annotation

    .line 1719
    invoke-static {}, Lio/rong/imkit/manager/SendImageManager;->getInstance()Lio/rong/imkit/manager/SendImageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1, p2}, Lio/rong/imkit/manager/SendImageManager;->sendImages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/util/List;Z)V

    .line 1720
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1721
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const-string v1, "RC:ImgMsg"

    invoke-virtual {p1, p2, v0, v1}, Lio/rong/imlib/RongIMClient;->sendTypingStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1844
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    const/16 v0, 0x43

    if-ne p2, v0, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_0

    .line 1845
    check-cast p1, Landroid/widget/EditText;

    .line 1846
    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p2

    .line 1847
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object p3

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p3, v0, v1, p1, p2}, Lio/rong/imkit/mention/RongMentionManager;->onDeleteClick(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Landroid/widget/EditText;I)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onLocationResult(DDLjava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 1732
    invoke-static/range {p1 .. p6}, Lio/rong/message/LocationMessage;->obtain(DDLjava/lang/String;Landroid/net/Uri;)Lio/rong/message/LocationMessage;

    move-result-object p1

    .line 1733
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, p3, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 1734
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    const/4 p3, 0x0

    move-object p4, p3

    check-cast p4, Ljava/lang/String;

    check-cast p3, Lio/rong/imlib/IRongCallback$ISendMessageCallback;

    invoke-virtual {p2, p1, p4, p4, p3}, Lio/rong/imkit/RongIM;->sendLocationMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    .line 1735
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1736
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const-string p4, "RC:LBSMsg"

    invoke-virtual {p1, p2, p3, p4}, Lio/rong/imlib/RongIMClient;->sendTypingStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onMenuClick(II)V
    .locals 8

    .line 1854
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mPublicServiceProfile:Lio/rong/imlib/model/PublicServiceProfile;

    if-eqz v0, :cond_3

    .line 1855
    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceProfile;->getMenu()Lio/rong/imlib/model/PublicServiceMenu;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceMenu;->getMenuItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/PublicServiceMenuItem;

    if-ltz p2, :cond_0

    .line 1857
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getSubMenuItems()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/PublicServiceMenuItem;

    .line 1860
    :cond_0
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getType()Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;

    move-result-object p2

    sget-object v0, Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;->View:Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;

    invoke-virtual {p2, v0}, Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1861
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/RongContext;->getPublicServiceMenuClickListener()Lio/rong/imkit/IPublicServiceMenuClickListener;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1862
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-interface {p2, v0, v1, p1}, Lio/rong/imkit/IPublicServiceMenuClickListener;->onClick(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/PublicServiceMenuItem;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 1864
    :cond_1
    new-instance p2, Landroid/content/Intent;

    const-string v0, "io.rong.imkit.intent.action.webview"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1865
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 1866
    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1867
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1868
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/support/v4/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    .line 1872
    :cond_2
    invoke-static {p1}, Lio/rong/message/PublicServiceCommandMessage;->obtain(Lio/rong/imlib/model/PublicServiceMenuItem;)Lio/rong/message/PublicServiceCommandMessage;

    move-result-object v4

    .line 1873
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const/4 p1, 0x0

    move-object v6, p1

    check-cast v6, Ljava/lang/String;

    new-instance v7, Lcom/yanhua/femv2/fragment/RongConversationFragment$39;

    invoke-direct {v7, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$39;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    move-object v5, v6

    invoke-virtual/range {v1 .. v7}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    :cond_3
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 1403
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->isFinishing()Z

    move-result v0

    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->finishing:Z

    .line 1404
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->finishing:Z

    if-eqz v0, :cond_0

    .line 1405
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->destroy()V

    goto :goto_0

    .line 1407
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->stopAudioThingsDependsOnVoipMode()V

    .line 1410
    :goto_0
    invoke-super {p0}, Lio/rong/imkit/fragment/UriFragment;->onPause()V

    return-void
.end method

.method public onPluginClicked(Lio/rong/imkit/plugin/IPluginModule;I)V
    .locals 0

    return-void
.end method

.method public onPluginToggleClick(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    const-string p1, "RCFragment"

    const-string p2, "onPluginToggleClick"

    .line 1807
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 1808
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->showTransAndSend(Z)V

    return-void
.end method

.method public onReadReceiptStateClick(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const/16 v0, 0x64

    if-ne p1, v0, :cond_0

    const/4 v0, 0x0

    .line 1795
    aget v0, p3, v0

    if-eqz v0, :cond_0

    .line 1796
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f100371

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/rong/imkit/RongExtension;->showRequestPermissionFailedAlter(Ljava/lang/String;)V

    goto :goto_0

    .line 1798
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0, p1, p2, p3}, Lio/rong/imkit/RongExtension;->onRequestPermissionResult(I[Ljava/lang/String;[I)Z

    :goto_0
    return-void
.end method

.method public onResendItemClick(Lio/rong/imlib/model/Message;)V
    .locals 3

    .line 1277
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/ImageMessage;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1278
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/ImageMessage;

    .line 1279
    invoke-virtual {v0}, Lio/rong/message/ImageMessage;->getRemoteUri()Landroid/net/Uri;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lio/rong/message/ImageMessage;->getRemoteUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "file"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1280
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;

    invoke-virtual {v0, p1, v2, v2, v1}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    .line 1282
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lio/rong/imlib/RongIMClient$SendImageMessageCallback;

    invoke-virtual {v0, p1, v2, v2, v1}, Lio/rong/imkit/RongIM;->sendImageMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$SendImageMessageCallback;)V

    goto :goto_0

    .line 1284
    :cond_1
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/LocationMessage;

    if-eqz v0, :cond_2

    .line 1285
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lio/rong/imlib/IRongCallback$ISendMessageCallback;

    invoke-virtual {v0, p1, v2, v2, v1}, Lio/rong/imkit/RongIM;->sendLocationMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    .line 1286
    :cond_2
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/MediaMessageContent;

    if-eqz v0, :cond_4

    .line 1287
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/MediaMessageContent;

    .line 1288
    invoke-virtual {v0}, Lio/rong/message/MediaMessageContent;->getMediaUrl()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1289
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;

    invoke-virtual {v0, p1, v2, v2, v1}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    .line 1291
    :cond_3
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;

    invoke-virtual {v0, p1, v2, v2, v1}, Lio/rong/imkit/RongIM;->sendMediaMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;)V

    goto :goto_0

    .line 1294
    :cond_4
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lio/rong/imlib/IRongCallback$ISendMessageCallback;

    invoke-virtual {v0, p1, v2, v2, v1}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    :goto_0
    return-void
.end method

.method public onResolveAdapter(Landroid/content/Context;)Lio/rong/imkit/widget/adapter/MessageListAdapter;
    .locals 1

    .line 758
    new-instance v0, Lcom/yanhua/femv2/adapter/RongMsgListAdapter;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/adapter/RongMsgListAdapter;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public onResume()V
    .locals 2

    .line 672
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    if-eqz v0, :cond_0

    const-string v0, "RongConversationFragment"

    const-string v1, "onResume when back from other activity."

    .line 673
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 674
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->resetEditTextLayoutDrawnStatus()V

    .line 679
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lio/rong/push/RongPushClient;->clearAllNotifications(Landroid/content/Context;)V

    .line 680
    invoke-super {p0}, Lio/rong/imkit/fragment/UriFragment;->onResume()V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 665
    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUnReadCount:I

    const-string v1, "unReadCount"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 666
    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    const-string v1, "newMessageCount"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 667
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    const-string v1, "listState"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 668
    invoke-super {p0, p1}, Lio/rong/imkit/fragment/UriFragment;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 1

    const/4 p1, 0x1

    if-ne p2, p1, :cond_0

    .line 647
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    if-eqz p1, :cond_1

    .line 648
    invoke-virtual {p1}, Lio/rong/imkit/RongExtension;->collapseExtension()V

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 651
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p2}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result p2

    .line 652
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result v0

    sub-int/2addr v0, p1

    if-ne p2, v0, :cond_1

    const/4 p1, 0x0

    .line 653
    iput p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageCount:I

    .line 654
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 655
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onSelectCustomerServiceGroup(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/CSGroupItem;",
            ">;)V"
        }
    .end annotation

    .line 1303
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->isActivityExist()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "RongConversationFragment"

    const-string v0, "onSelectCustomerServiceGroup Activity has finished"

    .line 1304
    invoke-static {p1, v0}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 1306
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1307
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v1, 0x0

    .line 1309
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1310
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/model/CSGroupItem;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSGroupItem;->getOnline()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1311
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/model/CSGroupItem;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSGroupItem;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1315
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_3

    .line 1316
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const/4 v1, 0x0

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lio/rong/imlib/RongIMClient;->selectCustomServiceGroup(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1318
    :cond_3
    new-instance v1, Lio/rong/imkit/widget/SingleChoiceDialog;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lio/rong/imkit/widget/SingleChoiceDialog;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 1319
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f1002f7

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/SingleChoiceDialog;->setTitle(Ljava/lang/String;)V

    .line 1320
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment$29;

    invoke-direct {v0, p0, v1, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$29;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Lio/rong/imkit/widget/SingleChoiceDialog;Ljava/util/List;)V

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/SingleChoiceDialog;->setOnOKButtonListener(Landroid/content/DialogInterface$OnClickListener;)V

    .line 1326
    new-instance p1, Lcom/yanhua/femv2/fragment/RongConversationFragment$30;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$30;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v1, p1}, Lio/rong/imkit/widget/SingleChoiceDialog;->setOnCancelButtonListener(Landroid/content/DialogInterface$OnClickListener;)V

    .line 1331
    invoke-virtual {v1}, Lio/rong/imkit/widget/SingleChoiceDialog;->show()V

    :goto_1
    return-void
.end method

.method public onSendToggleClick(Landroid/view/View;Ljava/lang/String;)V
    .locals 3

    .line 1677
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1678
    invoke-static {p2}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object p1

    .line 1679
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/mention/RongMentionManager;->onSendButtonClick()Lio/rong/imlib/model/MentionedInfo;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 1681
    invoke-virtual {p1, p2}, Lio/rong/message/TextMessage;->setMentionedInfo(Lio/rong/imlib/model/MentionedInfo;)V

    .line 1684
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, v0, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 1686
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    const/4 v0, 0x0

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$38;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$38;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    const-string v2, "\u6d4b\u8bd5"

    invoke-virtual {p2, p1, v2, v0, v1}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    :cond_1
    const-string p1, "RongConversationFragment"

    const-string p2, "text content must not be null"

    .line 1714
    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public onShowAnnounceView(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onShowStarAndTabletDialog(Ljava/lang/String;)V
    .locals 1

    .line 1672
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {v0, p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->showStar(Ljava/lang/String;)V

    return-void
.end method

.method public onStartCustomService(Ljava/lang/String;)V
    .locals 3

    .line 2723
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->csEnterTime:J

    .line 2724
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    sget-object v1, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_NO_SERVICE:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongExtension;->setExtensionBarMode(Lio/rong/imlib/model/CustomServiceMode;)V

    .line 2725
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mCustomUserInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v0, p1, v1, v2}, Lio/rong/imlib/RongIMClient;->startCustomService(Ljava/lang/String;Lio/rong/imlib/ICustomServiceListener;Lio/rong/imlib/model/CSCustomServiceInfo;)V

    return-void
.end method

.method public onStopCustomService(Ljava/lang/String;)V
    .locals 1

    .line 2729
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient;->stopCustomService(Ljava/lang/String;)V

    return-void
.end method

.method public onSwitchToggleClick(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    const-string p1, "RCFragment"

    const-string p2, "onSwitchToggleClick"

    .line 1742
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1743
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mIsViceToggle:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mIsViceToggle:Z

    .line 1744
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mIsViceToggle:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->showTransAndSend(Z)V

    .line 1745
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->robotType:Z

    if-eqz p1, :cond_0

    .line 1746
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lio/rong/imlib/RongIMClient;->switchToHumanMode(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 6

    if-nez p4, :cond_0

    add-int/2addr p2, p3

    neg-int p4, p3

    :cond_0
    move v3, p2

    move v4, p4

    .line 1825
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p3, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p2, p3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p3, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 1826
    invoke-virtual {p2, p3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 1827
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    if-eqz v4, :cond_2

    .line 1828
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const-string p4, "RC:TxtMsg"

    invoke-virtual {p1, p2, p3, p4}, Lio/rong/imlib/RongIMClient;->sendTypingStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1832
    :cond_1
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    .line 1833
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1832
    invoke-virtual/range {v0 .. v5}, Lio/rong/imkit/mention/RongMentionManager;->onTextEdit(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILjava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 632
    invoke-super {p0, p1, p2}, Lio/rong/imkit/fragment/UriFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 633
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->showMoreClickItem()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 634
    new-instance p1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    invoke-direct {p1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;-><init>()V

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f100304

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->title(Ljava/lang/String;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/fragment/RongConversationFragment$13;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$13;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {p1, p2}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->actionListener(Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object p1

    .line 639
    invoke-virtual {p1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->build()Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->clickAction:Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    .line 640
    invoke-static {}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->getInstance()Lio/rong/imkit/RongMessageItemLongClickActionManager;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->clickAction:Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    invoke-virtual {p1, p2}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->addMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)V

    :cond_0
    return-void
.end method

.method public onVoiceInputToggleTouch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 6

    const-string v0, "android.permission.RECORD_AUDIO"

    .line 1751
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1752
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1753
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_8

    const/16 p1, 0x64

    .line 1754
    invoke-static {p0, v0, p1}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/support/v4/app/Fragment;[Ljava/lang/String;I)Z

    goto/16 :goto_1

    .line 1758
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const v1, 0x7f1002d0

    const/4 v2, 0x0

    if-nez v0, :cond_3

    .line 1759
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/AudioPlayManager;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1760
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/AudioPlayManager;->stopPlay()V

    .line 1763
    :cond_1
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v0, v3}, Lio/rong/imkit/manager/AudioPlayManager;->isInNormalMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1764
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    const v0, 0x7f1003b1

    invoke-virtual {p2, v0}, Landroid/support/v4/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1768
    :cond_2
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v3, v4, v5}, Lio/rong/imkit/manager/AudioRecordManager;->startRecord(Landroid/view/View;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 1769
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastTouchY:F

    .line 1770
    iput-boolean v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUpDirection:Z

    .line 1771
    check-cast p1, Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 1772
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v3, 0x2

    const v4, 0x7f1002cf

    const/4 v5, 0x1

    if-ne v0, v3, :cond_5

    .line 1773
    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastTouchY:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    sub-float/2addr v0, v3

    iget v3, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mOffsetLimit:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_4

    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUpDirection:Z

    if-nez v0, :cond_4

    .line 1774
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/manager/AudioRecordManager;->willCancelRecord()V

    .line 1775
    iput-boolean v5, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUpDirection:Z

    .line 1776
    check-cast p1, Landroid/widget/Button;

    invoke-virtual {p1, v4}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 1777
    :cond_4
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mLastTouchY:F

    sub-float/2addr p2, v0

    iget v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mOffsetLimit:F

    neg-float v0, v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_7

    iget-boolean p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUpDirection:Z

    if-eqz p2, :cond_7

    .line 1778
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/manager/AudioRecordManager;->continueRecord()V

    .line 1779
    iput-boolean v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mUpDirection:Z

    .line 1780
    check-cast p1, Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 1782
    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eq v0, v5, :cond_6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_7

    .line 1783
    :cond_6
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/manager/AudioRecordManager;->stopRecord()V

    .line 1784
    check-cast p1, Landroid/widget/Button;

    invoke-virtual {p1, v4}, Landroid/widget/Button;->setText(I)V

    .line 1787
    :cond_7
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 1788
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mTargetId:Ljava/lang/String;

    const-string v1, "RC:VcMsg"

    invoke-virtual {p1, p2, v0, v1}, Lio/rong/imlib/RongIMClient;->sendTypingStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_1
    return-void
.end method

.method public onWarningDialog(Ljava/lang/String;)V
    .locals 3

    .line 1558
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1559
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1560
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1561
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1562
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x7f0c0105

    .line 1563
    invoke-virtual {v1, v2}, Landroid/view/Window;->setContentView(I)V

    const v2, 0x7f09032a

    .line 1564
    invoke-virtual {v1, v2}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1565
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090317

    .line 1566
    invoke-virtual {v1, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$35;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$35;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public resetMoreActionState()V
    .locals 2

    .line 721
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->hideMoreActionLayout()V

    .line 722
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setShowCheckbox(Z)V

    .line 723
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 724
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->moreActionStateListener:Lio/rong/imkit/actions/OnMoreActionStateListener;

    if-eqz v0, :cond_0

    .line 725
    invoke-interface {v0}, Lio/rong/imkit/actions/OnMoreActionStateListener;->onHiddenMoreActionLayout()V

    :cond_0
    return-void
.end method

.method public setMaxMessageSelectedCount(I)V
    .locals 1

    .line 742
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    if-eqz v0, :cond_0

    .line 743
    invoke-virtual {v0, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setMaxMessageSelectedCount(I)V

    :cond_0
    return-void
.end method

.method public setMoreActionState(Lio/rong/imkit/model/UIMessage;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 696
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 697
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v2, v0}, Lio/rong/imkit/model/UIMessage;->setChecked(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 700
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$14;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$14;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setMessageCheckedChanged(Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;)V

    .line 705
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$15;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment$15;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setSelectedCountDidExceed(Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;)V

    .line 710
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getMoreClickActions()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongExtension;->showMoreActionLayout(Ljava/util/List;)V

    .line 711
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setShowCheckbox(Z)V

    .line 712
    invoke-virtual {p1, v1}, Lio/rong/imkit/model/UIMessage;->setChecked(Z)V

    .line 713
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 714
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->moreActionStateListener:Lio/rong/imkit/actions/OnMoreActionStateListener;

    if-eqz p1, :cond_1

    .line 715
    invoke-interface {p1}, Lio/rong/imkit/actions/OnMoreActionStateListener;->onShownMoreActionLayout()V

    :cond_1
    return-void
.end method

.method public setMoreActionStateListener(Lio/rong/imkit/actions/OnMoreActionStateListener;)V
    .locals 0

    .line 692
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->moreActionStateListener:Lio/rong/imkit/actions/OnMoreActionStateListener;

    return-void
.end method

.method public shouldUpdateMessage(Lio/rong/imlib/model/Message;I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public showMoreClickItem()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public showNotificationView(Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1264
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1266
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1267
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public showQuitLocationSharingDialog(Landroid/app/Activity;)V
    .locals 3

    const v0, 0x7f10031a

    .line 1508
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f100390

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1002bf

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lio/rong/imkit/utilities/PromptPopupDialog;->newInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/utilities/PromptPopupDialog;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/RongConversationFragment$34;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment$34;-><init>(Lcom/yanhua/femv2/fragment/RongConversationFragment;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/utilities/PromptPopupDialog;->setPromptButtonClickedListener(Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;)Lio/rong/imkit/utilities/PromptPopupDialog;

    move-result-object p1

    .line 1512
    invoke-virtual {p1}, Lio/rong/imkit/utilities/PromptPopupDialog;->show()V

    return-void
.end method

.method protected updatePublicServiceMenu(Lio/rong/imlib/model/PublicServiceProfile;)V
    .locals 5

    .line 1222
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1223
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getMenu()Lio/rong/imlib/model/PublicServiceMenu;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1224
    invoke-virtual {v1}, Lio/rong/imlib/model/PublicServiceMenu;->getMenuItems()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_3

    .line 1225
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    if-eqz v2, :cond_3

    .line 1226
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mPublicServiceProfile:Lio/rong/imlib/model/PublicServiceProfile;

    .line 1227
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1229
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1230
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/PublicServiceMenuItem;

    .line 1231
    new-instance v2, Lio/rong/imkit/InputMenu;

    invoke-direct {v2}, Lio/rong/imkit/InputMenu;-><init>()V

    .line 1232
    invoke-virtual {v1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imkit/InputMenu;->title:Ljava/lang/String;

    .line 1233
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lio/rong/imkit/InputMenu;->subMenuList:Ljava/util/List;

    .line 1234
    invoke-virtual {v1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getSubMenuItems()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 1236
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1237
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imlib/model/PublicServiceMenuItem;

    .line 1238
    iget-object v4, v2, Lio/rong/imkit/InputMenu;->subMenuList:Ljava/util/List;

    invoke-virtual {v3}, Lio/rong/imlib/model/PublicServiceMenuItem;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1241
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1244
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/RongConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/RongExtension;->setInputMenu(Ljava/util/List;Z)V

    :cond_3
    return-void
.end method
