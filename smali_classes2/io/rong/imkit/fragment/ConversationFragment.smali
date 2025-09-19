.class public Lio/rong/imkit/fragment/ConversationFragment;
.super Lio/rong/imkit/fragment/UriFragment;
.source "ConversationFragment.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;
.implements Lio/rong/imkit/IExtensionClickListener;
.implements Lio/rong/imkit/plugin/location/IUserInfoProvider;
.implements Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;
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

.field private static final TAG:Ljava/lang/String; = "ConversationFragment"

.field private static final TIP_DEFAULT_MESSAGE_COUNT:I = 0x2

.field private static final UN_READ_COUNT:Ljava/lang/String; = "unReadCount"


# instance fields
.field private final CS_HUMAN_MODE_CUSTOMER_EXPIRE:I

.field private final CS_HUMAN_MODE_SEAT_EXPIRE:I

.field private clickAction:Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

.field private csEnterTime:J

.field private csEvaluate:Z

.field customServiceListener:Lio/rong/imlib/ICustomServiceListener;

.field private finishing:Z

.field private indexMessageTime:J

.field private mCSNeedToQuit:Z

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mCurrentConversationInfo:Lio/rong/imkit/model/ConversationInfo;

.field private mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

.field private mCustomUserInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

.field private mDraft:Ljava/lang/String;

.field private mEnableMention:Z

.field private mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

.field private mHasMoreLocalMessagesDown:Z

.field private mHasMoreLocalMessagesUp:Z

.field private mKitReceiver:Lio/rong/imkit/RongKitReceiver;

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

.field private mUnReadCount:I

.field private mUnreadMsgCountTv:Landroid/widget/TextView;

.field private mUnreadMsgLayout:Landroid/widget/LinearLayout;

.field private mUpDirection:Z

.field private moreActionStateListener:Lio/rong/imkit/actions/OnMoreActionStateListener;

.field private robotType:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 118
    invoke-direct {p0}, Lio/rong/imkit/fragment/UriFragment;-><init>()V

    const/4 v0, 0x0

    .line 133
    iput-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->finishing:Z

    const/4 v1, 0x1

    .line 177
    iput-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mHasMoreLocalMessagesUp:Z

    .line 178
    iput-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mHasMoreLocalMessagesDown:Z

    .line 181
    iput-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCSNeedToQuit:Z

    .line 195
    iput v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->CS_HUMAN_MODE_CUSTOMER_EXPIRE:I

    .line 196
    iput v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->CS_HUMAN_MODE_SEAT_EXPIRE:I

    .line 199
    new-instance v0, Lio/rong/imkit/fragment/ConversationFragment$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/fragment/ConversationFragment$1;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    .line 1021
    iput-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->robotType:Z

    .line 1023
    iput-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->csEvaluate:Z

    .line 1026
    new-instance v0, Lio/rong/imkit/fragment/ConversationFragment$19;

    invoke-direct {v0, p0}, Lio/rong/imkit/fragment/ConversationFragment$19;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/adapter/MessageListAdapter;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imkit/fragment/ConversationFragment;)I
    .locals 0

    .line 118
    iget p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUnReadCount:I

    return p0
.end method

.method static synthetic access$1000(Lio/rong/imkit/fragment/ConversationFragment;)J
    .locals 2

    .line 118
    iget-wide v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    return-wide v0
.end method

.method static synthetic access$1002(Lio/rong/imkit/fragment/ConversationFragment;J)J
    .locals 0

    .line 118
    iput-wide p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    return-wide p1
.end method

.method static synthetic access$102(Lio/rong/imkit/fragment/ConversationFragment;I)I
    .locals 0

    .line 118
    iput p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUnReadCount:I

    return p1
.end method

.method static synthetic access$1100(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/RongExtension;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    return-object p0
.end method

.method static synthetic access$1200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/ImageButton;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1300(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/TextView;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1400(Lio/rong/imkit/fragment/ConversationFragment;)I
    .locals 0

    .line 118
    iget p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    return p0
.end method

.method static synthetic access$1402(Lio/rong/imkit/fragment/ConversationFragment;I)I
    .locals 0

    .line 118
    iput p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    return p1
.end method

.method static synthetic access$1502(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 118
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mDraft:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1600(Lio/rong/imkit/fragment/ConversationFragment;)Ljava/util/List;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mLocationShareParticipants:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1602(Lio/rong/imkit/fragment/ConversationFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 118
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mLocationShareParticipants:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$1700(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 118
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->getNameFromCache(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Lio/rong/imkit/fragment/ConversationFragment;)Z
    .locals 0

    .line 118
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->isActivityExist()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/os/Bundle;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSavedInstanceState:Landroid/os/Bundle;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/LinearLayout;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUnreadMsgLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$2000(Lio/rong/imkit/fragment/ConversationFragment;)Z
    .locals 0

    .line 118
    iget-boolean p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mReadRec:Z

    return p0
.end method

.method static synthetic access$2100(Lio/rong/imkit/fragment/ConversationFragment;)Z
    .locals 0

    .line 118
    iget-boolean p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSyncReadStatus:Z

    return p0
.end method

.method static synthetic access$2200(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 0

    .line 118
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/fragment/ConversationFragment;->getLastMentionedMessageId(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/TextView;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUnreadMsgCountTv:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2400(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/widget/AbsListView$OnScrollListener;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    return-object p0
.end method

.method static synthetic access$2500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/CustomServiceConfig;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    return-object p0
.end method

.method static synthetic access$2502(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imlib/CustomServiceConfig;)Lio/rong/imlib/CustomServiceConfig;
    .locals 0

    .line 118
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    return-object p1
.end method

.method static synthetic access$2600(Lio/rong/imkit/fragment/ConversationFragment;)Z
    .locals 0

    .line 118
    iget-boolean p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->robotType:Z

    return p0
.end method

.method static synthetic access$2602(Lio/rong/imkit/fragment/ConversationFragment;Z)Z
    .locals 0

    .line 118
    iput-boolean p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->robotType:Z

    return p1
.end method

.method static synthetic access$2700(Lio/rong/imkit/fragment/ConversationFragment;)Z
    .locals 0

    .line 118
    iget-boolean p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->csEvaluate:Z

    return p0
.end method

.method static synthetic access$2702(Lio/rong/imkit/fragment/ConversationFragment;Z)Z
    .locals 0

    .line 118
    iput-boolean p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->csEvaluate:Z

    return p1
.end method

.method static synthetic access$2802(Lio/rong/imkit/fragment/ConversationFragment;Z)Z
    .locals 0

    .line 118
    iput-boolean p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCSNeedToQuit:Z

    return p1
.end method

.method static synthetic access$2900(Lio/rong/imkit/fragment/ConversationFragment;II)V
    .locals 0

    .line 118
    invoke-direct {p0, p1, p2}, Lio/rong/imkit/fragment/ConversationFragment;->startTimer(II)V

    return-void
.end method

.method static synthetic access$300(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/AutoRefreshListView;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    return-object p0
.end method

.method static synthetic access$3000(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)V
    .locals 0

    .line 118
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->csQuitEvaluate(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3100(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)V
    .locals 0

    .line 118
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->csQuit(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imkit/widget/CSEvaluateDialog;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    return-object p0
.end method

.method static synthetic access$3202(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/widget/CSEvaluateDialog;)Lio/rong/imkit/widget/CSEvaluateDialog;
    .locals 0

    .line 118
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    return-object p1
.end method

.method static synthetic access$3300(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)V
    .locals 0

    .line 118
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->csQuitEvaluateButtonClick(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3400(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/model/Event$PlayAudioEvent;)V
    .locals 0

    .line 118
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->handleAudioPlayEvent(Lio/rong/imkit/model/Event$PlayAudioEvent;)V

    return-void
.end method

.method static synthetic access$3500(Lio/rong/imkit/fragment/ConversationFragment;)I
    .locals 0

    .line 118
    iget p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mLastMentionMsgId:I

    return p0
.end method

.method static synthetic access$3502(Lio/rong/imkit/fragment/ConversationFragment;I)I
    .locals 0

    .line 118
    iput p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mLastMentionMsgId:I

    return p1
.end method

.method static synthetic access$3600(Lio/rong/imkit/fragment/ConversationFragment;)Landroid/os/Parcelable;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListViewState:Landroid/os/Parcelable;

    return-object p0
.end method

.method static synthetic access$3700(Lio/rong/imkit/fragment/ConversationFragment;Ljava/util/List;)V
    .locals 0

    .line 118
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->sendReadReceiptResponseIfNeeded(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$3800(Lio/rong/imkit/fragment/ConversationFragment;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 118
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->filterMessage(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lio/rong/imkit/fragment/ConversationFragment;)Z
    .locals 0

    .line 118
    iget-boolean p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mHasMoreLocalMessagesUp:Z

    return p0
.end method

.method static synthetic access$402(Lio/rong/imkit/fragment/ConversationFragment;Z)Z
    .locals 0

    .line 118
    iput-boolean p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mHasMoreLocalMessagesUp:Z

    return p1
.end method

.method static synthetic access$500(Lio/rong/imkit/fragment/ConversationFragment;)Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object p0
.end method

.method static synthetic access$600(Lio/rong/imkit/fragment/ConversationFragment;)Ljava/lang/String;
    .locals 0

    .line 118
    iget-object p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V
    .locals 0

    .line 118
    invoke-direct/range {p0 .. p5}, Lio/rong/imkit/fragment/ConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    return-void
.end method

.method static synthetic access$800(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V
    .locals 0

    .line 118
    invoke-direct {p0, p1, p2, p3}, Lio/rong/imkit/fragment/ConversationFragment;->getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$900(Lio/rong/imkit/fragment/ConversationFragment;)Z
    .locals 0

    .line 118
    iget-boolean p0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mHasMoreLocalMessagesDown:Z

    return p0
.end method

.method static synthetic access$902(Lio/rong/imkit/fragment/ConversationFragment;Z)Z
    .locals 0

    .line 118
    iput-boolean p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mHasMoreLocalMessagesDown:Z

    return p1
.end method

.method private csQuit(Ljava/lang/String;)V
    .locals 3

    .line 1135
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1136
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1138
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-nez v0, :cond_2

    .line 1139
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_3

    .line 1140
    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->robotType:Z

    invoke-virtual {p0, p1, v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->onCustomServiceWarning(Ljava/lang/String;ZZ)V

    goto :goto_1

    .line 1143
    :cond_2
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    .line 1146
    :cond_3
    :goto_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1147
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/model/Event$CSTerminateEvent;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lio/rong/imkit/model/Event$CSTerminateEvent;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_4
    return-void
.end method

.method private csQuitEvaluate(Ljava/lang/String;)V
    .locals 3

    .line 1172
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-nez v0, :cond_0

    .line 1173
    new-instance v0, Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lio/rong/imkit/widget/CSEvaluateDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 1174
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$20;

    invoke-direct {v1, p0, p1}, Lio/rong/imkit/fragment/ConversationFragment$20;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/CSEvaluateDialog;->setClickListener(Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;)V

    .line 1185
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    new-instance v0, Lio/rong/imkit/fragment/ConversationFragment$21;

    invoke-direct {v0, p0}, Lio/rong/imkit/fragment/ConversationFragment$21;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 1193
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    const-string v0, ""

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->showStar(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private csQuitEvaluateButtonClick(Ljava/lang/String;)V
    .locals 3

    .line 1152
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1153
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    .line 1154
    iput-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 1156
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1157
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1160
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    .line 1161
    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->robotType:Z

    invoke-virtual {p0, p1, v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->onCustomServiceWarning(Ljava/lang/String;ZZ)V

    goto :goto_0

    .line 1163
    :cond_2
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    .line 1166
    :goto_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_3

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1167
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/model/Event$CSTerminateEvent;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lio/rong/imkit/model/Event$CSTerminateEvent;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method private destroy()V
    .locals 10

    .line 1226
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lio/rong/imkit/RongIM;->clearMessagesUnreadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 1227
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1228
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1231
    :cond_0
    iget-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEnableMention:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 1232
    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 1233
    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1234
    :cond_1
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/mention/RongMentionManager;->destroyInstance(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 1236
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1237
    invoke-static {}, Lio/rong/imkit/manager/SendImageManager;->getInstance()Lio/rong/imkit/manager/SendImageManager;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/manager/SendImageManager;->cancelSendingImages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 1238
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lio/rong/imkit/RongIM;->quitChatRoom(Ljava/lang/String;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 1240
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCSNeedToQuit:Z

    if-eqz v0, :cond_4

    .line 1241
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lio/rong/imkit/fragment/ConversationFragment;->onStopCustomService(Ljava/lang/String;)V

    .line 1243
    :cond_4
    iget-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSyncReadStatus:Z

    if-eqz v0, :cond_6

    iget-wide v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSyncReadStatusMsgTime:J

    const-wide/16 v4, 0x0

    cmp-long v2, v0, v4

    if-lez v2, :cond_6

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 1245
    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 1246
    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1247
    :cond_5
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v4

    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v6, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    iget-wide v7, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSyncReadStatusMsgTime:J

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v9}, Lio/rong/imlib/RongIMClient;->syncConversationReadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JLio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 1250
    :cond_6
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lio/rong/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 1251
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->stopAudioThingsDependsOnVoipMode()V

    .line 1253
    :try_start_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mKitReceiver:Lio/rong/imkit/RongKitReceiver;

    if-eqz v0, :cond_7

    .line 1254
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mKitReceiver:Lio/rong/imkit/RongKitReceiver;

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1257
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1260
    :cond_7
    :goto_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCurrentConversationInfo:Lio/rong/imkit/model/ConversationInfo;

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->unregisterConversationInfo(Lio/rong/imkit/model/ConversationInfo;)V

    .line 1261
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->quitLocationSharing()V

    .line 1262
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0, v3}, Lio/rong/imkit/plugin/location/LocationManager;->setParticipantChangedListener(Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;)V

    .line 1263
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0, v3}, Lio/rong/imkit/plugin/location/LocationManager;->setUserInfoProvider(Lio/rong/imkit/plugin/location/IUserInfoProvider;)V

    .line 1264
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->unBindConversation()V

    .line 1265
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->destroyExtension()V

    return-void
.end method

.method private destroyExtension()V
    .locals 5

    .line 1276
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->getInputEditText()Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1277
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1278
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mDraft:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1279
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mDraft:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1280
    :cond_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mDraft:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mDraft:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 1281
    :cond_2
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v0, v2}, Lio/rong/imlib/RongIMClient;->saveTextMessageDraft(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 1282
    new-instance v1, Lio/rong/imkit/model/Event$DraftEvent;

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-direct {v1, v3, v4, v0}, Lio/rong/imkit/model/Event$DraftEvent;-><init>(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    .line 1283
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongContext;->getEventBus()Lio/rong/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, v1}, Lio/rong/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 1285
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->onDestroy()V

    .line 1286
    iput-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    return-void
.end method

.method private filterMessage(Ljava/util/List;)Ljava/util/List;
    .locals 6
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

    .line 2470
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_4

    .line 2471
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 2472
    :goto_0
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 2473
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    .line 2474
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 2475
    :cond_1
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v4

    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v5, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v5}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v5

    if-eq v4, v5, :cond_0

    .line 2476
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    move-object p1, v0

    :cond_4
    return-object p1
.end method

.method private getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V
    .locals 8

    .line 2280
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0, p4}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshStart(Lio/rong/imkit/widget/AutoRefreshListView$Mode;)V

    .line 2281
    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2282
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v1, v1, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    const-string p1, "ConversationFragment"

    const-string p2, "Should not get local message in chatroom"

    .line 2283
    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2286
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, -0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v0

    .line 2287
    :goto_0
    sget-object v1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    if-ne p4, v1, :cond_2

    sget-object p4, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->UP:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    goto :goto_1

    :cond_2
    sget-object p4, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->DOWN:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    .line 2288
    :goto_1
    new-instance v7, Lio/rong/imkit/fragment/ConversationFragment$32;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p4

    move v4, p3

    move v5, p5

    move v6, v0

    invoke-direct/range {v1 .. v6}, Lio/rong/imkit/fragment/ConversationFragment$32;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;III)V

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, v0

    move v5, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v7}, Lio/rong/imkit/fragment/ConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    return-void
.end method

.method private getLastMentionedMessageId(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    .line 2487
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$35;

    invoke-direct {v1, p0}, Lio/rong/imkit/fragment/ConversationFragment$35;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {v0, p1, p2, v1}, Lio/rong/imlib/RongIMClient;->getUnreadMentionedMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method private getListViewChildAt(I)Landroid/view/View;
    .locals 3

    .line 1965
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result v0

    .line 1966
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v1

    .line 1967
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    add-int/2addr p1, v0

    sub-int/2addr p1, v1

    invoke-virtual {v2, p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private getNameFromCache(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1711
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imkit/RongContext;->getUserInfoFromCache(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1712
    :cond_0
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private getPositionInAdapter(I)I
    .locals 1

    .line 1976
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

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

    .line 1971
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getHeaderViewsCount()I

    move-result v0

    add-int/2addr p1, v0

    return p1
.end method

.method private getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;I)V
    .locals 9

    .line 2411
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    sget-object v1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshStart(Lio/rong/imkit/widget/AutoRefreshListView$Mode;)V

    .line 2412
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2413
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v1, v1, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->onRefreshComplete(IIZ)V

    const-string p1, "ConversationFragment"

    const-string p2, "Should not get remote message in chatroom"

    .line 2414
    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2417
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    if-nez v0, :cond_1

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v0

    :goto_0
    move-wide v5, v0

    .line 2418
    new-instance v8, Lio/rong/imkit/fragment/ConversationFragment$34;

    invoke-direct {v8, p0, p3}, Lio/rong/imkit/fragment/ConversationFragment$34;-><init>(Lio/rong/imkit/fragment/ConversationFragment;I)V

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v7, p3

    invoke-virtual/range {v2 .. v8}, Lio/rong/imkit/fragment/ConversationFragment;->getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JILio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    return-void
.end method

.method private handleAudioPlayEvent(Lio/rong/imkit/model/Event$PlayAudioEvent;)V
    .locals 6

    const-string v0, "ConversationFragment"

    const-string v1, "PlayAudioEvent"

    .line 2074
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2076
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 2077
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    .line 2078
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    iget v3, p1, Lio/rong/imkit/model/Event$PlayAudioEvent;->messageId:I

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v2

    .line 2079
    iget-boolean p1, p1, Lio/rong/imkit/model/Event$PlayAudioEvent;->continuously:Z

    if-eqz p1, :cond_1

    if-ltz v2, :cond_1

    :cond_0
    if-gt v0, v1, :cond_1

    const/4 p1, 0x1

    add-int/2addr v2, p1

    add-int/lit8 v0, v0, 0x1

    .line 2083
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    if-eqz v3, :cond_0

    .line 2084
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    instance-of v4, v4, Lio/rong/message/VoiceMessage;

    if-eqz v4, :cond_0

    .line 2085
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

    .line 2086
    iput-boolean p1, v3, Lio/rong/imkit/model/UIMessage;->continuePlayAudio:Z

    .line 2087
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v2, v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    return-void
.end method

.method private isActivityExist()Z
    .locals 1

    .line 1356
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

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

    .line 2510
    iget-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mReadRec:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 2511
    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 2512
    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2513
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2514
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2515
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/Message;

    .line 2516
    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 2520
    :cond_2
    invoke-virtual {v2}, Lio/rong/imlib/model/ReadReceiptInfo;->isReadReceiptMessage()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Lio/rong/imlib/model/ReadReceiptInfo;->hasRespond()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2521
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2524
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_4

    .line 2525
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v0, v3}, Lio/rong/imlib/RongIMClient;->sendReadReceiptResponse(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/util/List;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    :cond_4
    return-void
.end method

.method private showNewMessage()V
    .locals 3

    .line 1984
    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 1985
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 1986
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 1987
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1988
    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    const/16 v1, 0x63

    if-le v0, v1, :cond_0

    .line 1989
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    const-string v1, "99+"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1991
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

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

.method private startTimer(II)V
    .locals 3

    .line 2597
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2598
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    int-to-long v1, p2

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method private stopAudioThingsDependsOnVoipMode()V
    .locals 2

    .line 1269
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/manager/AudioPlayManager;->isInVOIPMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1270
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/AudioPlayManager;->stopPlay()V

    .line 1272
    :cond_0
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/AudioRecordManager;->destroyRecord()V

    return-void
.end method

.method private stopTimer(I)V
    .locals 1

    .line 2602
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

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

    .line 512
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    if-eqz v0, :cond_0

    .line 513
    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCheckedMessage()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 2606
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method

.method public getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            "Ljava/lang/String;",
            "II",
            "Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;",
            "Lio/rong/imkit/fragment/IHistoryDataResultCallback<",
            "Ljava/util/List<",
            "Lio/rong/imlib/model/Message;",
            ">;>;)V"
        }
    .end annotation

    .line 2227
    sget-object v0, Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;->UP:Lio/rong/imkit/fragment/ConversationFragment$LoadMessageDirection;

    if-ne p5, v0, :cond_0

    .line 2228
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    new-instance v6, Lio/rong/imkit/fragment/ConversationFragment$30;

    invoke-direct {v6, p0, p6}, Lio/rong/imkit/fragment/ConversationFragment$30;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Lio/rong/imlib/RongIMClient;->getHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_1

    .line 2246
    :cond_0
    iget-object p3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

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

    .line 2250
    :goto_0
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-wide v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    new-instance v7, Lio/rong/imkit/fragment/ConversationFragment$31;

    invoke-direct {v7, p0, p6}, Lio/rong/imkit/fragment/ConversationFragment$31;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v7}, Lio/rong/imlib/RongIMClient;->getHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JIILio/rong/imlib/RongIMClient$ResultCallback;)V

    :goto_1
    return-void
.end method

.method public getMessageAdapter()Lio/rong/imkit/widget/adapter/MessageListAdapter;
    .locals 1

    .line 2197
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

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

    .line 500
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 501
    new-instance v1, Lio/rong/imkit/DeleteClickActions;

    invoke-direct {v1}, Lio/rong/imkit/DeleteClickActions;-><init>()V

    .line 502
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;)V
    .locals 2

    .line 866
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$16;

    invoke-direct {v1, p0}, Lio/rong/imkit/fragment/ConversationFragment$16;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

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

    .line 2392
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    new-instance v6, Lio/rong/imkit/fragment/ConversationFragment$33;

    invoke-direct {v6, p0, p6}, Lio/rong/imkit/fragment/ConversationFragment$33;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/fragment/IHistoryDataResultCallback;)V

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move v5, p5

    invoke-virtual/range {v0 .. v6}, Lio/rong/imlib/RongIMClient;->getRemoteHistoryMessages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JILio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 2610
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    return-object v0
.end method

.method public final getUserInfo(Ljava/lang/String;Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;)V
    .locals 1

    .line 441
    invoke-static {}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 443
    invoke-interface {p2, p1}, Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;->onGotUserInfo(Lio/rong/imlib/model/UserInfo;)V

    :cond_0
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 9

    .line 1333
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 1343
    :cond_0
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->isActivityExist()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-nez p1, :cond_1

    goto :goto_0

    .line 1346
    :cond_1
    new-instance v5, Lio/rong/message/InformationNotificationMessage;

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->adminTipWord:Ljava/lang/String;

    invoke-direct {v5, p1}, Lio/rong/message/InformationNotificationMessage;-><init>(Ljava/lang/String;)V

    .line 1347
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/4 v8, 0x0

    move-object v3, v4

    invoke-virtual/range {v1 .. v8}, Lio/rong/imkit/RongIM;->insertMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;JLio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_2
    :goto_0
    return v0

    .line 1335
    :cond_3
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->isActivityExist()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-nez p1, :cond_4

    goto :goto_1

    .line 1338
    :cond_4
    new-instance v5, Lio/rong/message/InformationNotificationMessage;

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipWord:Ljava/lang/String;

    invoke-direct {v5, p1}, Lio/rong/message/InformationNotificationMessage;-><init>(Ljava/lang/String;)V

    .line 1339
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/4 v8, 0x0

    move-object v3, v4

    invoke-virtual/range {v1 .. v8}, Lio/rong/imkit/RongIM;->insertMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;JLio/rong/imlib/RongIMClient$ResultCallback;)V

    :cond_5
    :goto_1
    return v0
.end method

.method public hideNotificationView(Landroid/view/View;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 907
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 909
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 910
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-nez p1, :cond_1

    .line 911
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public inflateNotificationView(I)Landroid/view/View;
    .locals 3

    .line 940
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected initFragment(Landroid/net/Uri;)V
    .locals 9

    .line 560
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-wide/16 v1, 0x0

    const-string v3, "indexMessageTime"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    .line 561
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initFragment : "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ",this="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", time = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "ConversationFragment"

    invoke-static {v3, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    if-eqz p1, :cond_9

    .line 563
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 564
    invoke-static {v3}, Lio/rong/imlib/model/Conversation$ConversationType;->valueOf(Ljava/lang/String;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    iput-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    const-string v3, "targetId"

    .line 565
    invoke-virtual {p1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    .line 568
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1, v3, v4}, Lio/rong/imkit/RongExtension;->setConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 569
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v5, Lio/rong/imkit/fragment/ConversationFragment$10;

    invoke-direct {v5, p0}, Lio/rong/imkit/fragment/ConversationFragment$10;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p1, v3, v4, v5}, Lio/rong/imlib/RongIMClient;->getTextMessageDraft(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 592
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-static {p1, v3}, Lio/rong/imkit/model/ConversationInfo;->obtain(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imkit/model/ConversationInfo;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCurrentConversationInfo:Lio/rong/imkit/model/ConversationInfo;

    .line 593
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p1

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCurrentConversationInfo:Lio/rong/imkit/model/ConversationInfo;

    invoke-virtual {p1, v3}, Lio/rong/imkit/RongContext;->registerConversationInfo(Lio/rong/imkit/model/ConversationInfo;)V

    .line 594
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mMsgListView:Landroid/view/View;

    sget v3, Lio/rong/imkit/R$id;->rc_notification_container:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    .line 596
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 597
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 598
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 599
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 600
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v3, "customServiceInfo"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/CSCustomServiceInfo;

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomUserInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    .line 603
    :cond_0
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object p1

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1, v3, v4, v5}, Lio/rong/imkit/plugin/location/LocationManager;->bindConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 604
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/rong/imkit/plugin/location/LocationManager;->setUserInfoProvider(Lio/rong/imkit/plugin/location/IUserInfoProvider;)V

    .line 605
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object p1

    new-instance v3, Lio/rong/imkit/fragment/ConversationFragment$11;

    invoke-direct {v3, p0}, Lio/rong/imkit/fragment/ConversationFragment$11;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p1, v3}, Lio/rong/imkit/plugin/location/LocationManager;->setParticipantChangedListener(Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;)V

    .line 684
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 685
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->isActivityExist()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v3, "createIfNotExist"

    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 686
    :goto_0
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lio/rong/imkit/R$integer;->rc_chatroom_first_pull_message_count:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    if-eqz p1, :cond_2

    .line 688
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v5, Lio/rong/imkit/fragment/ConversationFragment$12;

    invoke-direct {v5, p0}, Lio/rong/imkit/fragment/ConversationFragment$12;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p1, v4, v3, v5}, Lio/rong/imlib/RongIMClient;->joinChatRoom(Ljava/lang/String;ILio/rong/imlib/RongIMClient$OperationCallback;)V

    goto/16 :goto_3

    .line 707
    :cond_2
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v5, Lio/rong/imkit/fragment/ConversationFragment$13;

    invoke-direct {v5, p0}, Lio/rong/imkit/fragment/ConversationFragment$13;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p1, v4, v3, v5}, Lio/rong/imlib/RongIMClient;->joinExistChatRoom(Ljava/lang/String;ILio/rong/imlib/RongIMClient$OperationCallback;)V

    goto/16 :goto_3

    .line 725
    :cond_3
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq p1, v3, :cond_7

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne p1, v3, :cond_4

    goto :goto_1

    .line 753
    :cond_4
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 754
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->onStartCustomService(Ljava/lang/String;)V

    goto :goto_3

    .line 755
    :cond_5
    iget-boolean p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEnableMention:Z

    if-eqz p1, :cond_9

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 756
    invoke-virtual {p1, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 757
    invoke-virtual {p1, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 758
    :cond_6
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object p1

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v5}, Lio/rong/imkit/RongExtension;->getInputEditText()Landroid/widget/EditText;

    move-result-object v5

    invoke-virtual {p1, v3, v4, v5}, Lio/rong/imkit/mention/RongMentionManager;->createInstance(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Landroid/widget/EditText;)V

    goto :goto_3

    .line 727
    :cond_7
    :goto_1
    new-instance p1, Lio/rong/message/PublicServiceCommandMessage;

    invoke-direct {p1}, Lio/rong/message/PublicServiceCommandMessage;-><init>()V

    .line 728
    sget-object v3, Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;->Entry:Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;

    invoke-virtual {v3}, Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lio/rong/message/PublicServiceCommandMessage;->setCommand(Ljava/lang/String;)V

    .line 729
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v3, v4, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 730
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v3

    new-instance v4, Lio/rong/imkit/fragment/ConversationFragment$14;

    invoke-direct {v4, p0}, Lio/rong/imkit/fragment/ConversationFragment$14;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    const/4 v5, 0x0

    invoke-virtual {v3, p1, v5, v5, v4}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    .line 747
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne p1, v3, :cond_8

    .line 748
    sget-object p1, Lio/rong/imlib/model/Conversation$PublicServiceType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$PublicServiceType;

    goto :goto_2

    .line 750
    :cond_8
    sget-object p1, Lio/rong/imlib/model/Conversation$PublicServiceType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$PublicServiceType;

    .line 752
    :goto_2
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p0, p1, v3}, Lio/rong/imkit/fragment/ConversationFragment;->getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;)V

    .line 762
    :cond_9
    :goto_3
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    new-instance v5, Lio/rong/imkit/fragment/ConversationFragment$15;

    invoke-direct {v5, p0}, Lio/rong/imkit/fragment/ConversationFragment$15;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p1, v3, v4, v5}, Lio/rong/imlib/RongIMClient;->getConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 851
    iget-wide v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    cmp-long p1, v3, v1

    if-lez p1, :cond_a

    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->END:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    goto :goto_4

    :cond_a
    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    :goto_4
    move-object v7, p1

    .line 852
    iget-wide v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    cmp-long p1, v3, v1

    if-lez p1, :cond_b

    const/4 v8, 0x1

    goto :goto_5

    :cond_b
    const/4 v0, 0x3

    const/4 v8, 0x3

    .line 853
    :goto_5
    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const/16 v6, 0x1e

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lio/rong/imkit/fragment/ConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    .line 854
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/rong/eventbus/EventBus;->isRegistered(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    .line 855
    invoke-static {}, Lio/rong/eventbus/EventBus;->getDefault()Lio/rong/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/rong/eventbus/EventBus;->register(Ljava/lang/Object;)V

    :cond_c
    return-void
.end method

.method public isLocationSharing()Z
    .locals 1

    .line 1300
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager;->getInstance()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager;->isSharing()Z

    move-result v0

    return v0
.end method

.method protected messageSelectedCountDidExceed()V
    .locals 3

    .line 535
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_exceeded_max_limit:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 1701
    invoke-super {p0, p1, p2, p3}, Lio/rong/imkit/fragment/UriFragment;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x66

    if-ne p1, v0, :cond_0

    .line 1704
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    goto :goto_0

    .line 1706
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0, p1, p2, p3}, Lio/rong/imkit/RongExtension;->onActivityPluginResult(IILandroid/content/Intent;)V

    :goto_0
    return-void
.end method

.method public onBackPressed()Z
    .locals 4

    .line 1315
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->isExtensionExpanded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1316
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->collapseExtension()V

    return v1

    .line 1319
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v3, :cond_1

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 1320
    invoke-virtual {v0, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v3, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    .line 1322
    invoke-virtual {v0, v3}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1323
    iget-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->robotType:Z

    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->csEvaluate:Z

    const-string v3, ""

    invoke-virtual {p0, v2, v3, v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->onCustomServiceEvaluation(ZLjava/lang/String;ZZ)Z

    move-result v0

    return v0

    .line 1324
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->isMoreActionShown()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1325
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->resetMoreActionState()V

    return v1

    :cond_2
    return v2
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 221
    invoke-super {p0, p1}, Lio/rong/imkit/fragment/UriFragment;->onCreate(Landroid/os/Bundle;)V

    .line 222
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSavedInstanceState:Landroid/os/Bundle;

    if-eqz p1, :cond_0

    const-string v0, "newMessageCount"

    .line 224
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    const-string v0, "listState"

    .line 225
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListViewState:Landroid/os/Parcelable;

    :cond_0
    const-string p1, "ConversationFragment"

    const-string v0, "onCreate"

    .line 227
    invoke-static {p1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    invoke-static {}, Lio/rong/imkit/manager/InternalModuleManager;->getInstance()Lio/rong/imkit/manager/InternalModuleManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/InternalModuleManager;->onLoaded()V

    .line 230
    :try_start_0
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$bool;->rc_enable_mentioned_message:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEnableMention:Z
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v0, "rc_enable_mentioned_message not found in rc_config.xml"

    .line 232
    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$bool;->rc_read_receipt:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mReadRec:Z

    .line 237
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$bool;->rc_enable_sync_read_status:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSyncReadStatus:Z
    :try_end_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    const-string v1, "rc_read_receipt not found in rc_config.xml"

    .line 239
    invoke-static {p1, v1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    invoke-virtual {v0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    .line 243
    :goto_1
    new-instance p1, Lio/rong/imkit/RongKitReceiver;

    invoke-direct {p1}, Lio/rong/imkit/RongKitReceiver;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mKitReceiver:Lio/rong/imkit/RongKitReceiver;

    .line 244
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "android.intent.action.PHONE_STATE"

    .line 245
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "android.intent.action.NEW_OUTGOING_CALL"

    .line 246
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 248
    :try_start_2
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mKitReceiver:Lio/rong/imkit/RongKitReceiver;

    invoke-virtual {v0, v1, p1}, Landroid/support/v4/app/FragmentActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    .line 250
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 256
    sget p3, Lio/rong/imkit/R$layout;->rc_fr_conversation:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 257
    sget p2, Lio/rong/imkit/R$id;->rc_extension:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/RongExtension;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    .line 258
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {p2, p0}, Lio/rong/imkit/RongExtension;->setFragment(Landroid/support/v4/app/Fragment;)V

    .line 259
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x428c0000    # 70.0f

    mul-float p2, p2, p3

    iput p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mOffsetLimit:F

    .line 261
    sget p2, Lio/rong/imkit/R$id;->rc_layout_msg_list:I

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/fragment/ConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mMsgListView:Landroid/view/View;

    .line 262
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mMsgListView:Landroid/view/View;

    sget p3, Lio/rong/imkit/R$id;->rc_list:I

    invoke-virtual {p0, p2, p3}, Lio/rong/imkit/fragment/ConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lio/rong/imkit/widget/AutoRefreshListView;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    .line 263
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->requestDisallowInterceptTouchEvent(Z)V

    .line 264
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    sget-object p3, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->BOTH:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->setMode(Lio/rong/imkit/widget/AutoRefreshListView$Mode;)V

    .line 265
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p0, p2}, Lio/rong/imkit/fragment/ConversationFragment;->onResolveAdapter(Landroid/content/Context;)Lio/rong/imkit/widget/adapter/MessageListAdapter;

    move-result-object p2

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    .line 266
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    iget-object p3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 268
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    new-instance p3, Lio/rong/imkit/fragment/ConversationFragment$2;

    invoke-direct {p3, p0}, Lio/rong/imkit/fragment/ConversationFragment$2;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->setOnRefreshListener(Lio/rong/imkit/widget/AutoRefreshListView$OnRefreshListener;)V

    .line 288
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    new-instance p3, Lio/rong/imkit/fragment/ConversationFragment$3;

    invoke-direct {p3, p0}, Lio/rong/imkit/fragment/ConversationFragment$3;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/AutoRefreshListView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 310
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/RongContext;->getNewMessageState()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 311
    sget p2, Lio/rong/imkit/R$id;->rc_new_message_number:I

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/fragment/ConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

    .line 312
    sget p2, Lio/rong/imkit/R$id;->rc_new_message_count:I

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/fragment/ConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    .line 313
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    new-instance p3, Lio/rong/imkit/fragment/ConversationFragment$4;

    invoke-direct {p3, p0}, Lio/rong/imkit/fragment/ConversationFragment$4;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 323
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/RongContext;->getUnreadMessageState()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 324
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mMsgListView:Landroid/view/View;

    sget p3, Lio/rong/imkit/R$id;->rc_unread_message_layout:I

    invoke-virtual {p0, p2, p3}, Lio/rong/imkit/fragment/ConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUnreadMsgLayout:Landroid/widget/LinearLayout;

    .line 325
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mMsgListView:Landroid/view/View;

    sget p3, Lio/rong/imkit/R$id;->rc_unread_message_count:I

    invoke-virtual {p0, p2, p3}, Lio/rong/imkit/fragment/ConversationFragment;->findViewById(Landroid/view/View;I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUnreadMsgCountTv:Landroid/widget/TextView;

    .line 328
    :cond_1
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p2, p0}, Lio/rong/imkit/widget/AutoRefreshListView;->addOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 330
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    new-instance p3, Lio/rong/imkit/fragment/ConversationFragment$5;

    invoke-direct {p3, p0}, Lio/rong/imkit/fragment/ConversationFragment$5;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p2, p3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setOnItemHandlerListener(Lio/rong/imkit/widget/adapter/MessageListAdapter$OnItemHandlerListener;)V

    .line 358
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->showNewMessage()V

    .line 360
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p2

    new-instance p3, Lio/rong/imkit/fragment/ConversationFragment$6;

    invoke-direct {p3, p0, p1}, Lio/rong/imkit/fragment/ConversationFragment$6;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-object p1
.end method

.method public onCustomServiceEvaluation(ZLjava/lang/String;ZZ)Z
    .locals 6

    .line 1446
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->isActivityExist()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    if-eqz p4, :cond_5

    .line 1448
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/16 p4, 0x3c

    .line 1451
    :try_start_0
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v4, Lio/rong/imkit/R$integer;->rc_custom_service_evaluation_interval:I

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p4
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1453
    invoke-virtual {v0}, Landroid/content/res/Resources$NotFoundException;->printStackTrace()V

    .line 1455
    :goto_0
    iget-wide v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->csEnterTime:J

    sub-long/2addr v2, v4

    mul-int/lit16 p4, p4, 0x3e8

    int-to-long v4, p4

    cmp-long p4, v2, v4

    if-gez p4, :cond_2

    if-nez p1, :cond_2

    .line 1456
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/support/v4/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p1, :cond_0

    .line 1457
    invoke-virtual {p1}, Landroid/view/inputmethod/InputMethodManager;->isActive()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 1458
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 1459
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroid/support/v4/app/FragmentActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p2

    const/4 p3, 0x2

    invoke-virtual {p1, p2, p3}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1462
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    .line 1463
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryCount()I

    move-result p2

    if-lez p2, :cond_1

    .line 1464
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    goto :goto_1

    .line 1466
    :cond_1
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :goto_1
    const/4 p1, 0x0

    return p1

    .line 1470
    :cond_2
    new-instance p1, Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p4

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-direct {p1, p4, v0}, Lio/rong/imkit/widget/CSEvaluateDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 1471
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p1, p0}, Lio/rong/imkit/widget/CSEvaluateDialog;->setClickListener(Lio/rong/imkit/widget/CSEvaluateDialog$EvaluateClickListener;)V

    .line 1472
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    new-instance p4, Lio/rong/imkit/fragment/ConversationFragment$25;

    invoke-direct {p4, p0}, Lio/rong/imkit/fragment/ConversationFragment$25;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {p1, p4}, Lio/rong/imkit/widget/CSEvaluateDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 1480
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz p1, :cond_3

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->evaluateType:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    sget-object p4, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->EVA_UNIFIED:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    invoke-virtual {p1, p4}, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1481
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget-boolean p2, p2, Lio/rong/imlib/CustomServiceConfig;->isReportResolveStatus:Z

    invoke-virtual {p1, p2}, Lio/rong/imkit/widget/CSEvaluateDialog;->showStarMessage(Z)V

    goto :goto_2

    :cond_3
    if-eqz p3, :cond_4

    .line 1483
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {p1, v1}, Lio/rong/imkit/widget/CSEvaluateDialog;->showRobot(Z)V

    goto :goto_2

    .line 1485
    :cond_4
    invoke-virtual {p0, p2}, Lio/rong/imkit/fragment/ConversationFragment;->onShowStarAndTabletDialog(Ljava/lang/String;)V

    goto :goto_2

    .line 1489
    :cond_5
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    .line 1490
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryCount()I

    move-result p2

    if-lez p2, :cond_6

    .line 1491
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    goto :goto_2

    .line 1493
    :cond_6
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_7
    :goto_2
    return v1
.end method

.method public onCustomServiceWarning(Ljava/lang/String;ZZ)V
    .locals 3

    .line 1401
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->isActivityExist()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "ConversationFragment"

    const-string p2, "Activity has finished"

    .line 1402
    invoke-static {p1, p2}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1405
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1406
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1407
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1408
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1409
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 1410
    sget v2, Lio/rong/imkit/R$layout;->rc_cs_alert_warning:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setContentView(I)V

    .line 1411
    sget v2, Lio/rong/imkit/R$id;->rc_cs_msg:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1412
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1414
    sget p1, Lio/rong/imkit/R$id;->rc_btn_ok:I

    invoke-virtual {v1, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$24;

    invoke-direct {v1, p0, v0, p2, p3}, Lio/rong/imkit/fragment/ConversationFragment$24;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Landroid/app/AlertDialog;ZZ)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 1292
    invoke-static {}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->getInstance()Lio/rong/imkit/RongMessageItemLongClickActionManager;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->clickAction:Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->removeMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)V

    .line 1293
    iget-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->finishing:Z

    if-nez v0, :cond_0

    .line 1294
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->destroy()V

    .line 1296
    :cond_0
    invoke-super {p0}, Lio/rong/imkit/fragment/UriFragment;->onDestroy()V

    return-void
.end method

.method public onEditTextClick(Landroid/widget/EditText;)V
    .locals 0

    return-void
.end method

.method public onEmoticonToggleClick(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    return-void
.end method

.method public final onEvaluateCanceled()V
    .locals 2

    .line 2586
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-eqz v0, :cond_0

    .line 2587
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    const/4 v0, 0x0

    .line 2588
    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 2590
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2591
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_1
    return-void
.end method

.method public final onEvaluateSubmit()V
    .locals 2

    .line 2575
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    if-eqz v0, :cond_0

    .line 2576
    invoke-virtual {v0}, Lio/rong/imkit/widget/CSEvaluateDialog;->destroy()V

    const/4 v0, 0x0

    .line 2577
    iput-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    .line 2579
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    sget-object v1, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->NONE:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2580
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_1
    return-void
.end method

.method public onEventBackgroundThread(Lio/rong/imkit/model/Event$PlayAudioEvent;)V
    .locals 2

    .line 2065
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$29;

    invoke-direct {v1, p0, p1}, Lio/rong/imkit/fragment/ConversationFragment$29;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/model/Event$PlayAudioEvent;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ConnectEvent;)V
    .locals 10

    .line 2114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ConnectEvent : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ConnectEvent;->getConnectStatus()Z

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ConversationFragment"

    invoke-static {v0, p1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2115
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result p1

    if-nez p1, :cond_2

    .line 2116
    iget-wide v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->END:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    goto :goto_0

    :cond_0
    sget-object p1, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    :goto_0
    move-object v8, p1

    .line 2117
    iget-wide v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    const/4 p1, 0x1

    const/4 v9, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x3

    const/4 v9, 0x3

    .line 2118
    :goto_1
    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v6, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const/16 v7, 0x1e

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lio/rong/imkit/fragment/ConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$FileMessageEvent;)V
    .locals 4

    .line 1919
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 1920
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

    const-string v2, "ConversationFragment"

    invoke-static {v2, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1922
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 1923
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1924
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    if-lez v1, :cond_1

    .line 1925
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v1

    instance-of v1, v1, Lio/rong/message/MediaMessageContent;

    if-eqz v1, :cond_1

    .line 1926
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v1

    if-ltz v1, :cond_1

    .line 1928
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    .line 1929
    invoke-virtual {v2, v0}, Lio/rong/imkit/model/UIMessage;->setMessage(Lio/rong/imlib/model/Message;)V

    .line 1930
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getProgress()I

    move-result v3

    invoke-virtual {v2, v3}, Lio/rong/imkit/model/UIMessage;->setProgress(I)V

    .line 1931
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    instance-of v2, v2, Lio/rong/message/FileMessage;

    if-eqz v2, :cond_0

    .line 1932
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    check-cast v2, Lio/rong/message/FileMessage;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$FileMessageEvent;->getProgress()I

    move-result p1

    iput p1, v2, Lio/rong/message/FileMessage;->progress:I

    .line 1934
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {p1, v0}, Lio/rong/imkit/model/UIMessage;->setMessage(Lio/rong/imlib/model/Message;)V

    :cond_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessageDeleteEvent;)V
    .locals 3

    const-string v0, "ConversationFragment"

    const-string v1, "MessageDeleteEvent"

    .line 1786
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1788
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageDeleteEvent;->getMessageIds()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1789
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageDeleteEvent;->getMessageIds()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    .line 1790
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v0

    if-ltz v0, :cond_0

    .line 1792
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->remove(I)V

    goto :goto_0

    .line 1795
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$MessageRecallEvent;)V
    .locals 4

    const-string v0, "ConversationFragment"

    const-string v1, "MessageRecallEvent"

    .line 1816
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1818
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageRecallEvent;->isRecallSuccess()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1819
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageRecallEvent;->getRecallNotificationMessage()Lio/rong/message/RecallNotificationMessage;

    move-result-object v0

    .line 1820
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessageRecallEvent;->getMessageId()I

    move-result p1

    int-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_3

    .line 1822
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    .line 1823
    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    instance-of v2, v2, Lio/rong/message/VoiceMessage;

    if-eqz v2, :cond_0

    .line 1824
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/manager/AudioPlayManager;->stopPlay()V

    .line 1826
    :cond_0
    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    instance-of v2, v2, Lio/rong/message/FileMessage;

    if-eqz v2, :cond_1

    .line 1827
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v2

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Lio/rong/imkit/RongIM;->cancelDownloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 1829
    :cond_1
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1, v0}, Lio/rong/imkit/model/UIMessage;->setContent(Lio/rong/imlib/model/MessageContent;)V

    .line 1830
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 1831
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    .line 1832
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->getPositionInListView(I)I

    move-result v2

    if-lt v2, v0, :cond_3

    if-gt v2, v1, :cond_3

    .line 1834
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0, p1, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_0

    .line 1838
    :cond_2
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    sget v0, Lio/rong/imkit/R$string;->rc_recall_failed:I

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

    const-string v0, "ConversationFragment"

    const-string v1, "MessagesClearEvent"

    .line 1808
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1809
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessagesClearEvent;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$MessagesClearEvent;->getType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1810
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->clear()V

    .line 1811
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$OnMessageSendErrorEvent;)V
    .locals 0

    .line 1998
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnMessageSendErrorEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->onEventMainThread(Lio/rong/imlib/model/Message;)V

    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$OnReceiveMessageEvent;)V
    .locals 9

    .line 2002
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 2003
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

    const-string v2, "ConversationFragment"

    invoke-static {v2, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2004
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    .line 2005
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v3

    .line 2006
    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v4, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    .line 2007
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2008
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->shouldUpdateMessage(Lio/rong/imlib/model/Message;I)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 2009
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getLeft()I

    move-result v1

    if-nez v1, :cond_1

    .line 2010
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2011
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v1

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1, v3}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2012
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v1

    sget-object v3, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v1, v3}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2013
    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mReadRec:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getUId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2014
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v5

    invoke-virtual {v1, v3, v4, v5, v6}, Lio/rong/imlib/RongIMClient;->sendReadReceiptMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;J)V

    .line 2019
    :cond_0
    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mReadRec:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSyncReadStatus:Z

    if-eqz v1, :cond_1

    .line 2020
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v3

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v6

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Lio/rong/imlib/RongIMClient;->syncConversationReadStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;JLio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 2024
    :cond_1
    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSyncReadStatus:Z

    if-eqz v1, :cond_2

    .line 2025
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v3

    iput-wide v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mSyncReadStatusMsgTime:J

    .line 2027
    :cond_2
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    const/4 v3, 0x1

    if-lez v1, :cond_4

    .line 2028
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lio/rong/common/SystemUtils;->isInBackground(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 2029
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message$ReceivedStatus;->setRead()V

    .line 2030
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v4

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getReceivedStatus()Lio/rong/imlib/model/Message$ReceivedStatus;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v5, v6}, Lio/rong/imlib/RongIMClient;->setMessageReceivedStatus(ILio/rong/imlib/model/Message$ReceivedStatus;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 2031
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v1

    sget-object v4, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v1, v4}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2032
    invoke-static {}, Lio/rong/imkit/manager/UnReadMessageManager;->getInstance()Lio/rong/imkit/manager/UnReadMessageManager;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imkit/manager/UnReadMessageManager;->onMessageReceivedStatusChanged()V

    .line 2035
    :cond_3
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v4, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v1, v4}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->robotType:Z

    if-nez v1, :cond_4

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz v1, :cond_4

    iget v1, v1, Lio/rong/imlib/CustomServiceConfig;->adminTipTime:I

    if-lez v1, :cond_4

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget-object v1, v1, Lio/rong/imlib/CustomServiceConfig;->adminTipWord:Ljava/lang/String;

    .line 2039
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 2040
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget v1, v1, Lio/rong/imlib/CustomServiceConfig;->adminTipTime:I

    mul-int/lit8 v1, v1, 0x3c

    mul-int/lit16 v1, v1, 0x3e8

    invoke-direct {p0, v3, v1}, Lio/rong/imkit/fragment/ConversationFragment;->startTimer(II)V

    .line 2043
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mList.getCount(): "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v4}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " getLastVisiblePosition:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v4}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2045
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    .line 2046
    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result v1

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v2

    sub-int/2addr v1, v2

    const/4 v2, 0x2

    if-le v1, v2, :cond_5

    sget-object v1, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    .line 2047
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v2

    if-eq v1, v2, :cond_5

    .line 2049
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CHATROOM:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v1, v2, :cond_5

    .line 2050
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v1, v2, :cond_5

    .line 2051
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->APP_PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v1, v2, :cond_5

    .line 2052
    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PUBLIC_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-eq v0, v1, :cond_5

    .line 2054
    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    add-int/2addr v0, v3

    iput v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    .line 2055
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->showNewMessage()V

    .line 2059
    :cond_5
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->onEventMainThread(Lio/rong/imlib/model/Message;)V

    :cond_6
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;)V
    .locals 6

    .line 2095
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    if-eqz v0, :cond_1

    .line 2096
    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 2097
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    :goto_0
    if-gt v0, v1, :cond_1

    .line 2099
    invoke-direct {p0, v0}, Lio/rong/imkit/fragment/ConversationFragment;->getPositionInAdapter(I)I

    move-result v2

    .line 2100
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    .line 2101
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessageId()I

    move-result v4

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v5

    invoke-virtual {v5}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 2102
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$OnReceiveMessageProgressEvent;->getProgress()I

    move-result p1

    invoke-virtual {v3, p1}, Lio/rong/imkit/model/UIMessage;->setProgress(I)V

    .line 2103
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->isResumed()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 2104
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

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

    const-string v0, "ConversationFragment"

    const-string v1, "PublicServiceFollowableEvent"

    .line 1800
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 1802
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$PublicServiceFollowableEvent;->isFollow()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1803
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ReadReceiptEvent;)V
    .locals 6

    const-string v0, "ConversationFragment"

    const-string v1, "ReadReceiptEvent"

    .line 2166
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2167
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2168
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 2169
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2170
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Message$MessageDirection;->RECEIVE:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2171
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptEvent;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    check-cast p1, Lio/rong/message/ReadReceiptMessage;

    .line 2172
    invoke-virtual {p1}, Lio/rong/message/ReadReceiptMessage;->getLastMessageSendTime()J

    move-result-wide v0

    .line 2173
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_1

    .line 2174
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    .line 2175
    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    invoke-virtual {v3, v4}, Lio/rong/imlib/model/Message$MessageDirection;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2176
    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$SentStatus;->SENT:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v3, v4, :cond_0

    .line 2177
    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v3

    cmp-long v5, v0, v3

    if-ltz v5, :cond_0

    .line 2178
    sget-object v3, Lio/rong/imlib/model/Message$SentStatus;->READ:Lio/rong/imlib/model/Message$SentStatus;

    invoke-virtual {v2, v3}, Lio/rong/imkit/model/UIMessage;->setSentStatus(Lio/rong/imlib/model/Message$SentStatus;)V

    .line 2179
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v2

    .line 2180
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v3}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v3

    .line 2181
    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->getPositionInListView(I)I

    move-result v4

    if-lt v4, v2, :cond_0

    if-gt v4, v3, :cond_0

    .line 2183
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v3

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2, p1, v3, v4}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;)V
    .locals 5

    const-string v0, "ConversationFragment"

    const-string v1, "ReadReceiptRequestEvent"

    .line 1716
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1718
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1719
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1720
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1721
    :goto_0
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1722
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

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

    .line 1723
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    .line 1724
    invoke-virtual {v2}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v3

    if-nez v3, :cond_1

    .line 1726
    new-instance v3, Lio/rong/imlib/model/ReadReceiptInfo;

    invoke-direct {v3}, Lio/rong/imlib/model/ReadReceiptInfo;-><init>()V

    .line 1727
    invoke-virtual {v2, v3}, Lio/rong/imkit/model/UIMessage;->setReadReceiptInfo(Lio/rong/imlib/model/ReadReceiptInfo;)V

    .line 1729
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

    .line 1732
    invoke-virtual {v3, v4}, Lio/rong/imlib/model/ReadReceiptInfo;->setIsReadReceiptMessage(Z)V

    .line 1733
    invoke-virtual {v3, v0}, Lio/rong/imlib/model/ReadReceiptInfo;->setHasRespond(Z)V

    .line 1734
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1735
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1736
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v3

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptRequestEvent;->getTargetId()Ljava/lang/String;

    move-result-object p1

    new-instance v4, Lio/rong/imkit/fragment/ConversationFragment$27;

    invoke-direct {v4, p0, v2}, Lio/rong/imkit/fragment/ConversationFragment$27;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/model/UIMessage;)V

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

    const-string v0, "ConversationFragment"

    const-string v1, "ReadReceiptResponseEvent"

    .line 1756
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1758
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1759
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongContext;->isReadReceiptConversationType(Lio/rong/imlib/model/Conversation$ConversationType;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1760
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1761
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;->getTargetId()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 1762
    :goto_0
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 1763
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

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

    .line 1764
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    .line 1765
    invoke-virtual {v1}, Lio/rong/imkit/model/UIMessage;->getReadReceiptInfo()Lio/rong/imlib/model/ReadReceiptInfo;

    move-result-object v2

    if-nez v2, :cond_1

    .line 1767
    new-instance v2, Lio/rong/imlib/model/ReadReceiptInfo;

    invoke-direct {v2}, Lio/rong/imlib/model/ReadReceiptInfo;-><init>()V

    const/4 v3, 0x1

    .line 1768
    invoke-virtual {v2, v3}, Lio/rong/imlib/model/ReadReceiptInfo;->setIsReadReceiptMessage(Z)V

    .line 1769
    invoke-virtual {v1, v2}, Lio/rong/imkit/model/UIMessage;->setReadReceiptInfo(Lio/rong/imlib/model/ReadReceiptInfo;)V

    .line 1771
    :cond_1
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$ReadReceiptResponseEvent;->getResponseUserIdList()Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {v2, p1}, Lio/rong/imlib/model/ReadReceiptInfo;->setRespondUserIdList(Ljava/util/HashMap;)V

    .line 1772
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result p1

    .line 1773
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    .line 1774
    invoke-direct {p0, v0}, Lio/rong/imkit/fragment/ConversationFragment;->getPositionInListView(I)I

    move-result v2

    if-lt v2, p1, :cond_3

    if-gt v2, v1, :cond_3

    .line 1776
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v0}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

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

    const-string v0, "ConversationFragment"

    const-string v1, "RemoteMessageRecallEvent"

    .line 1843
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1845
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->getMessageId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v0

    .line 1846
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v1

    .line 1847
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v2

    if-ltz v0, :cond_2

    .line 1849
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    .line 1850
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    instance-of v4, v4, Lio/rong/message/VoiceMessage;

    if-eqz v4, :cond_0

    .line 1851
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imkit/manager/AudioPlayManager;->stopPlay()V

    .line 1853
    :cond_0
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    instance-of v4, v4, Lio/rong/message/FileMessage;

    if-eqz v4, :cond_1

    .line 1854
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v4

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lio/rong/imkit/RongIM;->cancelDownloadMediaMessage(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    .line 1856
    :cond_1
    invoke-virtual {p1}, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->getRecallNotificationMessage()Lio/rong/message/RecallNotificationMessage;

    move-result-object p1

    invoke-virtual {v3, p1}, Lio/rong/imkit/model/UIMessage;->setContent(Lio/rong/imlib/model/MessageContent;)V

    .line 1857
    invoke-direct {p0, v0}, Lio/rong/imkit/fragment/ConversationFragment;->getPositionInListView(I)I

    move-result p1

    if-lt p1, v1, :cond_2

    if-gt p1, v2, :cond_2

    .line 1859
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v0}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p1, v0, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_2
    return-void
.end method

.method public onEventMainThread(Lio/rong/imkit/model/GroupUserInfo;)V
    .locals 7

    .line 1940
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

    const-string v1, "ConversationFragment"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1941
    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getGroupId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1944
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    .line 1945
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v1

    .line 1946
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v2}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_3

    .line 1948
    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v4, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imkit/model/UIMessage;

    .line 1949
    invoke-virtual {v4}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getUserId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    .line 1950
    invoke-virtual {v4, v5}, Lio/rong/imkit/model/UIMessage;->setNickName(Z)V

    .line 1951
    invoke-virtual {v4}, Lio/rong/imkit/model/UIMessage;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 1953
    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lio/rong/imlib/model/UserInfo;->setName(Ljava/lang/String;)V

    .line 1954
    invoke-virtual {v4, v5}, Lio/rong/imkit/model/UIMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 1956
    :cond_1
    invoke-direct {p0, v3}, Lio/rong/imkit/fragment/ConversationFragment;->getPositionInListView(I)I

    move-result v4

    if-lt v4, v1, :cond_2

    if-gt v4, v2, :cond_2

    .line 1958
    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v3}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v5

    iget-object v6, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v4, v3, v5, v6}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/Message;)V
    .locals 5

    .line 1865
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

    const-string v1, "ConversationFragment"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1867
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 1868
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1869
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v0

    if-lez v0, :cond_4

    .line 1870
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->findPosition(J)I

    move-result v0

    if-ltz v0, :cond_0

    .line 1872
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v1, p1}, Lio/rong/imkit/model/UIMessage;->setMessage(Lio/rong/imlib/model/Message;)V

    .line 1873
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v0}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1, v0, v2, v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    goto :goto_0

    .line 1875
    :cond_0
    invoke-static {p1}, Lio/rong/imkit/model/UIMessage;->obtain(Lio/rong/imlib/model/Message;)Lio/rong/imkit/model/UIMessage;

    move-result-object v0

    .line 1876
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v1

    instance-of v1, v1, Lio/rong/message/CSPullLeaveMessage;

    if-eqz v1, :cond_1

    .line 1877
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    invoke-virtual {v0, v1}, Lio/rong/imkit/model/UIMessage;->setCsConfig(Lio/rong/imlib/CustomServiceConfig;)V

    .line 1879
    :cond_1
    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v1

    .line 1880
    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne v3, v4, :cond_2

    .line 1881
    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getSentStatus()Lio/rong/imlib/model/Message$SentStatus;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Message$SentStatus;->SENDING:Lio/rong/imlib/model/Message$SentStatus;

    if-ne v3, v4, :cond_2

    .line 1882
    invoke-virtual {v0}, Lio/rong/imkit/model/UIMessage;->getSentTime()J

    move-result-wide v1

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v3

    invoke-virtual {v3}, Lio/rong/imlib/RongIMClient;->getDeltaTime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 1883
    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/model/UIMessage;->setSentTime(J)V

    .line 1885
    :cond_2
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v1, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getPositionBySendTime(J)I

    move-result v1

    .line 1886
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->add(Ljava/lang/Object;I)V

    .line 1887
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 1893
    :goto_0
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lio/rong/imlib/MessageTag;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/MessageTag;

    .line 1894
    iget v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    const/4 v2, 0x0

    if-gtz v1, :cond_3

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lio/rong/imlib/MessageTag;->flag()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 1895
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->setTranscriptMode(I)V

    .line 1896
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$28;

    invoke-direct {v1, p0}, Lio/rong/imkit/fragment/ConversationFragment$28;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/AutoRefreshListView;->post(Ljava/lang/Runnable;)Z

    .line 1904
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0, v2}, Lio/rong/imkit/widget/AutoRefreshListView;->setTranscriptMode(I)V

    .line 1906
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1907
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getMessageDirection()Lio/rong/imlib/model/Message$MessageDirection;

    move-result-object p1

    sget-object v0, Lio/rong/imlib/model/Message$MessageDirection;->SEND:Lio/rong/imlib/model/Message$MessageDirection;

    if-ne p1, v0, :cond_4

    iget-boolean p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->robotType:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    if-eqz p1, :cond_4

    iget p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipTime:I

    if-lez p1, :cond_4

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget-object p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipWord:Ljava/lang/String;

    .line 1911
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 1912
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomServiceConfig:Lio/rong/imlib/CustomServiceConfig;

    iget p1, p1, Lio/rong/imlib/CustomServiceConfig;->userTipTime:I

    mul-int/lit8 p1, p1, 0x3c

    mul-int/lit16 p1, p1, 0x3e8

    invoke-direct {p0, v2, p1}, Lio/rong/imkit/fragment/ConversationFragment;->startTimer(II)V

    :cond_4
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/PublicServiceProfile;)V
    .locals 6

    const-string v0, "ConversationFragment"

    const-string v1, "publicServiceProfile"

    .line 2148
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_3

    .line 2149
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getTargetId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2150
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 2151
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    :goto_0
    if-gt v0, v1, :cond_2

    .line 2153
    invoke-direct {p0, v0}, Lio/rong/imkit/fragment/ConversationFragment;->getPositionInAdapter(I)I

    move-result v2

    .line 2154
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    if-eqz v3, :cond_1

    .line 2155
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 2156
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getTargetId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getTargetId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2157
    :cond_0
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v3, v2, v4, v5}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2161
    :cond_2
    invoke-virtual {p0, p1}, Lio/rong/imkit/fragment/ConversationFragment;->updatePublicServiceMenu(Lio/rong/imlib/model/PublicServiceProfile;)V

    :cond_3
    return-void
.end method

.method public onEventMainThread(Lio/rong/imlib/model/UserInfo;)V
    .locals 6

    .line 2123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "userInfo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConversationFragment"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2124
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getFirstVisiblePosition()I

    move-result v0

    .line 2125
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v1}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result v1

    const/4 v2, 0x0

    .line 2127
    :goto_0
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 2128
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v3, v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imkit/model/UIMessage;

    .line 2129
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getSenderUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 2130
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->isNickName()Z

    move-result v4

    if-nez v4, :cond_1

    .line 2131
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v4

    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v4, v5}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 2132
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 2133
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 2134
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 2135
    invoke-virtual {v3}, Lio/rong/imkit/model/UIMessage;->getMessage()Lio/rong/imlib/model/Message;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/model/MessageContent;->getUserInfo()Lio/rong/imlib/model/UserInfo;

    move-result-object v4

    invoke-virtual {v3, v4}, Lio/rong/imkit/model/UIMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    goto :goto_1

    .line 2137
    :cond_0
    invoke-virtual {v3, p1}, Lio/rong/imkit/model/UIMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 2139
    :goto_1
    invoke-direct {p0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->getPositionInListView(I)I

    move-result v3

    if-lt v3, v0, :cond_1

    if-gt v3, v1, :cond_1

    .line 2141
    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {p0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->getListViewChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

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

    .line 2537
    iget-wide v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_0

    .line 2538
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->clear()V

    .line 2539
    iput-wide v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->indexMessageTime:J

    .line 2540
    iget-object v5, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v6, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const/16 v7, 0x1e

    sget-object v8, Lio/rong/imkit/widget/AutoRefreshListView$Mode;->START:Lio/rong/imkit/widget/AutoRefreshListView$Mode;

    const/4 v9, 0x1

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lio/rong/imkit/fragment/ConversationFragment;->getHistoryMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;ILio/rong/imkit/widget/AutoRefreshListView$Mode;I)V

    goto :goto_0

    .line 2542
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v0

    invoke-virtual {p1, v0}, Lio/rong/imkit/widget/AutoRefreshListView;->setSelection(I)V

    .line 2543
    iget p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    if-lez p1, :cond_1

    const/4 p1, 0x0

    .line 2544
    iput p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    .line 2545
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2546
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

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

    .line 1529
    invoke-static {}, Lio/rong/imkit/manager/SendImageManager;->getInstance()Lio/rong/imkit/manager/SendImageManager;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1, p2}, Lio/rong/imkit/manager/SendImageManager;->sendImages(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/util/List;Z)V

    .line 1530
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1531
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const-string v1, "RC:ImgMsg"

    invoke-virtual {p1, p2, v0, v1}, Lio/rong/imlib/RongIMClient;->sendTypingStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 1646
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    const/16 v0, 0x43

    if-ne p2, v0, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_0

    .line 1647
    check-cast p1, Landroid/widget/EditText;

    .line 1648
    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p2

    .line 1649
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object p3

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {p3, v0, v1, p1, p2}, Lio/rong/imkit/mention/RongMentionManager;->onDeleteClick(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Landroid/widget/EditText;I)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public onLocationResult(DDLjava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 1542
    invoke-static/range {p1 .. p6}, Lio/rong/message/LocationMessage;->obtain(DDLjava/lang/String;Landroid/net/Uri;)Lio/rong/message/LocationMessage;

    move-result-object p1

    .line 1543
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    iget-object p3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, p3, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 1544
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3, p3, p3}, Lio/rong/imkit/RongIM;->sendLocationMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    .line 1545
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1546
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const-string p4, "RC:LBSMsg"

    invoke-virtual {p1, p2, p3, p4}, Lio/rong/imlib/RongIMClient;->sendTypingStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onMenuClick(II)V
    .locals 8

    .line 1656
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mPublicServiceProfile:Lio/rong/imlib/model/PublicServiceProfile;

    if-eqz v0, :cond_3

    .line 1657
    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceProfile;->getMenu()Lio/rong/imlib/model/PublicServiceMenu;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceMenu;->getMenuItems()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/PublicServiceMenuItem;

    if-ltz p2, :cond_0

    .line 1659
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getSubMenuItems()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/PublicServiceMenuItem;

    .line 1661
    :cond_0
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getType()Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;

    move-result-object p2

    sget-object v0, Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;->View:Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;

    invoke-virtual {p2, v0}, Lio/rong/imlib/model/PublicServiceMenu$PublicServiceMenuItemType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1662
    invoke-static {}, Lio/rong/imkit/RongContext;->getInstance()Lio/rong/imkit/RongContext;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/RongContext;->getPublicServiceMenuClickListener()Lio/rong/imkit/IPublicServiceMenuClickListener;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1663
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-interface {p2, v0, v1, p1}, Lio/rong/imkit/IPublicServiceMenuClickListener;->onClick(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/PublicServiceMenuItem;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 1665
    :cond_1
    new-instance p2, Landroid/content/Intent;

    const-string v0, "io.rong.imkit.intent.action.webview"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1666
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v0, 0x10000000

    .line 1667
    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1668
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getUrl()Ljava/lang/String;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1669
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/support/v4/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    .line 1673
    :cond_2
    invoke-static {p1}, Lio/rong/message/PublicServiceCommandMessage;->obtain(Lio/rong/imlib/model/PublicServiceMenuItem;)Lio/rong/message/PublicServiceCommandMessage;

    move-result-object v4

    .line 1674
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v1

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lio/rong/imkit/fragment/ConversationFragment$26;

    invoke-direct {v7, p0}, Lio/rong/imkit/fragment/ConversationFragment$26;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual/range {v1 .. v7}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    :cond_3
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 1205
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->isFinishing()Z

    move-result v0

    iput-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->finishing:Z

    .line 1206
    iget-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->finishing:Z

    if-eqz v0, :cond_0

    .line 1207
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->destroy()V

    goto :goto_0

    .line 1209
    :cond_0
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->stopAudioThingsDependsOnVoipMode()V

    .line 1211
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

    .line 1600
    aget v0, p3, v0

    if-eqz v0, :cond_0

    .line 1601
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lio/rong/imkit/R$string;->rc_permission_grant_needed:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/rong/imkit/RongExtension;->showRequestPermissionFailedAlter(Ljava/lang/String;)V

    goto :goto_0

    .line 1603
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0, p1, p2, p3}, Lio/rong/imkit/RongExtension;->onRequestPermissionResult(I[Ljava/lang/String;[I)Z

    :goto_0
    return-void
.end method

.method public onResendItemClick(Lio/rong/imlib/model/Message;)V
    .locals 3

    .line 950
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/ImageMessage;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 951
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/ImageMessage;

    .line 952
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

    .line 953
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;

    invoke-virtual {v0, p1, v1, v1, v2}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    .line 955
    :cond_0
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Lio/rong/imlib/RongIMClient$SendImageMessageCallback;

    invoke-virtual {v0, p1, v1, v1, v2}, Lio/rong/imkit/RongIM;->sendImageMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/RongIMClient$SendImageMessageCallback;)V

    goto :goto_0

    .line 957
    :cond_1
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/LocationMessage;

    if-eqz v0, :cond_2

    .line 958
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    invoke-virtual {v0, p1, v1, v1, v1}, Lio/rong/imkit/RongIM;->sendLocationMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    .line 959
    :cond_2
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/MediaMessageContent;

    if-eqz v0, :cond_4

    .line 960
    invoke-virtual {p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/MediaMessageContent;

    .line 961
    invoke-virtual {v0}, Lio/rong/message/MediaMessageContent;->getMediaUrl()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 962
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;

    invoke-virtual {v0, p1, v1, v1, v2}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_0

    .line 964
    :cond_3
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;

    invoke-virtual {v0, p1, v1, v1, v2}, Lio/rong/imkit/RongIM;->sendMediaMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;)V

    goto :goto_0

    .line 967
    :cond_4
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    move-object v2, v1

    check-cast v2, Lio/rong/imlib/IRongCallback$ISendMessageCallback;

    invoke-virtual {v0, p1, v1, v1, v2}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    :goto_0
    return-void
.end method

.method public onResolveAdapter(Landroid/content/Context;)Lio/rong/imkit/widget/adapter/MessageListAdapter;
    .locals 1

    .line 555
    new-instance v0, Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-direct {v0, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public onResume()V
    .locals 2

    .line 431
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    if-eqz v0, :cond_0

    const-string v0, "ConversationFragment"

    const-string v1, "onResume when back from other activity."

    .line 432
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->resetEditTextLayoutDrawnStatus()V

    .line 435
    :cond_0
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lio/rong/push/RongPushClient;->clearAllNotifications(Landroid/content/Context;)V

    .line 436
    invoke-super {p0}, Lio/rong/imkit/fragment/UriFragment;->onResume()V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 423
    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUnReadCount:I

    const-string v1, "unReadCount"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 424
    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    const-string v1, "newMessageCount"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 425
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    const-string v1, "listState"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 426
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

    .line 405
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lio/rong/imkit/RongExtension;->collapseExtension()V

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 407
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {p2}, Lio/rong/imkit/widget/AutoRefreshListView;->getLastVisiblePosition()I

    move-result p2

    .line 408
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mList:Lio/rong/imkit/widget/AutoRefreshListView;

    invoke-virtual {v0}, Lio/rong/imkit/widget/AutoRefreshListView;->getCount()I

    move-result v0

    sub-int/2addr v0, p1

    if-ne p2, v0, :cond_1

    const/4 p1, 0x0

    .line 409
    iput p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageCount:I

    .line 410
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageBtn:Landroid/widget/ImageButton;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 411
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNewMessageTextView:Landroid/widget/TextView;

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

    .line 986
    invoke-direct {p0}, Lio/rong/imkit/fragment/ConversationFragment;->isActivityExist()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "ConversationFragment"

    const-string v0, "onSelectCustomerServiceGroup Activity has finished"

    .line 987
    invoke-static {p1, v0}, Lio/rong/common/RLog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 991
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 992
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v1, 0x0

    .line 993
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 994
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/model/CSGroupItem;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSGroupItem;->getOnline()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 995
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/model/CSGroupItem;

    invoke-virtual {v2}, Lio/rong/imlib/model/CSGroupItem;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 998
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_3

    .line 999
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lio/rong/imlib/RongIMClient;->selectCustomServiceGroup(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1002
    :cond_3
    new-instance v1, Lio/rong/imkit/widget/SingleChoiceDialog;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lio/rong/imkit/widget/SingleChoiceDialog;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 1003
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lio/rong/imkit/R$string;->rc_cs_select_group:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/SingleChoiceDialog;->setTitle(Ljava/lang/String;)V

    .line 1004
    new-instance v0, Lio/rong/imkit/fragment/ConversationFragment$17;

    invoke-direct {v0, p0, v1, p1}, Lio/rong/imkit/fragment/ConversationFragment$17;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Lio/rong/imkit/widget/SingleChoiceDialog;Ljava/util/List;)V

    invoke-virtual {v1, v0}, Lio/rong/imkit/widget/SingleChoiceDialog;->setOnOKButtonListener(Landroid/content/DialogInterface$OnClickListener;)V

    .line 1012
    new-instance p1, Lio/rong/imkit/fragment/ConversationFragment$18;

    invoke-direct {p1, p0}, Lio/rong/imkit/fragment/ConversationFragment$18;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {v1, p1}, Lio/rong/imkit/widget/SingleChoiceDialog;->setOnCancelButtonListener(Landroid/content/DialogInterface$OnClickListener;)V

    .line 1018
    invoke-virtual {v1}, Lio/rong/imkit/widget/SingleChoiceDialog;->show()V

    return-void
.end method

.method public onSendToggleClick(Landroid/view/View;Ljava/lang/String;)V
    .locals 2

    .line 1513
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1518
    :cond_0
    invoke-static {p2}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object p1

    .line 1519
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/mention/RongMentionManager;->onSendButtonClick()Lio/rong/imlib/model/MentionedInfo;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1521
    invoke-virtual {p1, p2}, Lio/rong/message/TextMessage;->setMentionedInfo(Lio/rong/imlib/model/MentionedInfo;)V

    .line 1523
    :cond_1
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p2, v0, p1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p1

    .line 1524
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, Lio/rong/imlib/IRongCallback$ISendMessageCallback;

    invoke-virtual {p2, p1, v0, v0, v1}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "ConversationFragment"

    const-string p2, "text content must not be null"

    .line 1514
    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onShowAnnounceView(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onShowStarAndTabletDialog(Ljava/lang/String;)V
    .locals 1

    .line 1508
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mEvaluateDialg:Lio/rong/imkit/widget/CSEvaluateDialog;

    invoke-virtual {v0, p1}, Lio/rong/imkit/widget/CSEvaluateDialog;->showStar(Ljava/lang/String;)V

    return-void
.end method

.method public onStartCustomService(Ljava/lang/String;)V
    .locals 3

    .line 2558
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->csEnterTime:J

    .line 2559
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    sget-object v1, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_NO_SERVICE:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongExtension;->setExtensionBarMode(Lio/rong/imlib/model/CustomServiceMode;)V

    .line 2560
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mCustomUserInfo:Lio/rong/imlib/model/CSCustomServiceInfo;

    invoke-virtual {v0, p1, v1, v2}, Lio/rong/imlib/RongIMClient;->startCustomService(Ljava/lang/String;Lio/rong/imlib/ICustomServiceListener;Lio/rong/imlib/model/CSCustomServiceInfo;)V

    return-void
.end method

.method public onStopCustomService(Ljava/lang/String;)V
    .locals 1

    .line 2570
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient;->stopCustomService(Ljava/lang/String;)V

    return-void
.end method

.method public onSwitchToggleClick(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 0

    .line 1552
    iget-boolean p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->robotType:Z

    if-eqz p1, :cond_0

    .line 1553
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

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

    .line 1632
    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p3, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p2, p3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p3, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p2, p3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 1634
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v4, :cond_3

    .line 1635
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const-string p4, "RC:TxtMsg"

    invoke-virtual {p1, p2, p3, p4}, Lio/rong/imlib/RongIMClient;->sendTypingStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 1633
    :cond_2
    :goto_0
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v0 .. v5}, Lio/rong/imkit/mention/RongMentionManager;->onTextEdit(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;IILjava/lang/String;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 387
    invoke-super {p0, p1, p2}, Lio/rong/imkit/fragment/UriFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 388
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->showMoreClickItem()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 389
    new-instance p1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    invoke-direct {p1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;-><init>()V

    .line 390
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lio/rong/imkit/R$string;->rc_dialog_item_message_more:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->title(Ljava/lang/String;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object p1

    new-instance p2, Lio/rong/imkit/fragment/ConversationFragment$7;

    invoke-direct {p2, p0}, Lio/rong/imkit/fragment/ConversationFragment$7;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    .line 391
    invoke-virtual {p1, p2}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->actionListener(Lio/rong/imkit/widget/provider/MessageItemLongClickAction$MessageItemLongClickListener;)Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;

    move-result-object p1

    .line 397
    invoke-virtual {p1}, Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Builder;->build()Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->clickAction:Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    .line 398
    invoke-static {}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->getInstance()Lio/rong/imkit/RongMessageItemLongClickActionManager;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->clickAction:Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    invoke-virtual {p1, p2}, Lio/rong/imkit/RongMessageItemLongClickActionManager;->addMessageItemLongClickAction(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)V

    :cond_0
    return-void
.end method

.method public onVoiceInputToggleTouch(Landroid/view/View;Landroid/view/MotionEvent;)V
    .locals 5

    const-string v0, "android.permission.RECORD_AUDIO"

    .line 1559
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1560
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/imkit/utilities/PermissionCheckUtil;->checkPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1561
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    const/16 p1, 0x64

    .line 1562
    invoke-static {p0, v0, p1}, Lio/rong/imkit/utilities/PermissionCheckUtil;->requestPermissions(Landroid/support/v4/app/Fragment;[Ljava/lang/String;I)Z

    :cond_0
    return-void

    .line 1566
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    .line 1567
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/AudioPlayManager;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1568
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/manager/AudioPlayManager;->stopPlay()V

    .line 1570
    :cond_2
    invoke-static {}, Lio/rong/imkit/manager/AudioPlayManager;->getInstance()Lio/rong/imkit/manager/AudioPlayManager;

    move-result-object v0

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/rong/imkit/manager/AudioPlayManager;->isInNormalMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 1571
    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    sget v0, Lio/rong/imkit/R$string;->rc_voip_occupying:I

    invoke-virtual {p2, v0}, Landroid/support/v4/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1572
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1575
    :cond_3
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v4, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v4}, Lio/rong/imkit/manager/AudioRecordManager;->startRecord(Landroid/view/View;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 1576
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iput p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mLastTouchY:F

    .line 1577
    iput-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUpDirection:Z

    .line 1578
    check-cast p1, Landroid/widget/Button;

    sget p2, Lio/rong/imkit/R$string;->rc_audio_input_hover:I

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 1579
    :cond_4
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_6

    .line 1580
    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mLastTouchY:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v0, v2

    iget v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mOffsetLimit:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_5

    iget-boolean v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUpDirection:Z

    if-nez v0, :cond_5

    .line 1581
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/manager/AudioRecordManager;->willCancelRecord()V

    .line 1582
    iput-boolean v3, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUpDirection:Z

    .line 1583
    check-cast p1, Landroid/widget/Button;

    sget p2, Lio/rong/imkit/R$string;->rc_audio_input:I

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 1584
    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mLastTouchY:F

    sub-float/2addr p2, v0

    iget v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mOffsetLimit:F

    neg-float v0, v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_8

    iget-boolean p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUpDirection:Z

    if-eqz p2, :cond_8

    .line 1585
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/manager/AudioRecordManager;->continueRecord()V

    .line 1586
    iput-boolean v1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mUpDirection:Z

    .line 1587
    check-cast p1, Landroid/widget/Button;

    sget p2, Lio/rong/imkit/R$string;->rc_audio_input_hover:I

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 1589
    :cond_6
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eq v0, v3, :cond_7

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_8

    .line 1590
    :cond_7
    invoke-static {}, Lio/rong/imkit/manager/AudioRecordManager;->getInstance()Lio/rong/imkit/manager/AudioRecordManager;

    move-result-object p2

    invoke-virtual {p2}, Lio/rong/imkit/manager/AudioRecordManager;->stopRecord()V

    .line 1591
    check-cast p1, Landroid/widget/Button;

    sget p2, Lio/rong/imkit/R$string;->rc_audio_input:I

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(I)V

    .line 1593
    :cond_8
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object p2, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, p2}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 1594
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mTargetId:Ljava/lang/String;

    const-string v1, "RC:VcMsg"

    invoke-virtual {p1, p2, v0, v1}, Lio/rong/imlib/RongIMClient;->sendTypingStatus(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public onWarningDialog(Ljava/lang/String;)V
    .locals 3

    .line 1369
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1370
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1371
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1372
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1373
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 1374
    sget v2, Lio/rong/imkit/R$layout;->rc_cs_alert_warning:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->setContentView(I)V

    .line 1375
    sget v2, Lio/rong/imkit/R$id;->rc_cs_msg:I

    invoke-virtual {v1, v2}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1376
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1378
    sget p1, Lio/rong/imkit/R$id;->rc_btn_ok:I

    invoke-virtual {v1, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$23;

    invoke-direct {v1, p0, v0}, Lio/rong/imkit/fragment/ConversationFragment$23;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Landroid/app/AlertDialog;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public resetMoreActionState()V
    .locals 2

    .line 485
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {v0}, Lio/rong/imkit/RongExtension;->hideMoreActionLayout()V

    .line 486
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setShowCheckbox(Z)V

    .line 487
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v0}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 488
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->moreActionStateListener:Lio/rong/imkit/actions/OnMoreActionStateListener;

    if-eqz v0, :cond_0

    .line 489
    invoke-interface {v0}, Lio/rong/imkit/actions/OnMoreActionStateListener;->onHiddenMoreActionLayout()V

    :cond_0
    return-void
.end method

.method public setMaxMessageSelectedCount(I)V
    .locals 1

    .line 526
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    if-eqz v0, :cond_0

    .line 527
    invoke-virtual {v0, p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setMaxMessageSelectedCount(I)V

    :cond_0
    return-void
.end method

.method public setMoreActionState(Lio/rong/imkit/model/UIMessage;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 457
    :goto_0
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getCount()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 458
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {v2, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/model/UIMessage;

    invoke-virtual {v2, v0}, Lio/rong/imkit/model/UIMessage;->setChecked(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 460
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$8;

    invoke-direct {v1, p0}, Lio/rong/imkit/fragment/ConversationFragment$8;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setMessageCheckedChanged(Lio/rong/imkit/widget/adapter/MessageListAdapter$OnMessageCheckedChanged;)V

    .line 466
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$9;

    invoke-direct {v1, p0}, Lio/rong/imkit/fragment/ConversationFragment$9;-><init>(Lio/rong/imkit/fragment/ConversationFragment;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setSelectedCountDidExceed(Lio/rong/imkit/widget/adapter/MessageListAdapter$OnSelectedCountDidExceed;)V

    .line 472
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    invoke-virtual {p0}, Lio/rong/imkit/fragment/ConversationFragment;->getMoreClickActions()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongExtension;->showMoreActionLayout(Ljava/util/List;)V

    .line 473
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->setShowCheckbox(Z)V

    .line 474
    invoke-virtual {p1, v1}, Lio/rong/imkit/model/UIMessage;->setChecked(Z)V

    .line 475
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mListAdapter:Lio/rong/imkit/widget/adapter/MessageListAdapter;

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/MessageListAdapter;->notifyDataSetChanged()V

    .line 476
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->moreActionStateListener:Lio/rong/imkit/actions/OnMoreActionStateListener;

    if-eqz p1, :cond_1

    .line 477
    invoke-interface {p1}, Lio/rong/imkit/actions/OnMoreActionStateListener;->onShownMoreActionLayout()V

    :cond_1
    return-void
.end method

.method public setMoreActionStateListener(Lio/rong/imkit/actions/OnMoreActionStateListener;)V
    .locals 0

    .line 448
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->moreActionStateListener:Lio/rong/imkit/actions/OnMoreActionStateListener;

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

    if-nez p1, :cond_0

    return-void

    .line 925
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    return-void

    .line 930
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 931
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mNotificationContainer:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public showQuitLocationSharingDialog(Landroid/app/Activity;)V
    .locals 3

    .line 1304
    sget v0, Lio/rong/imkit/R$string;->rc_ext_warning:I

    invoke-virtual {p0, v0}, Lio/rong/imkit/fragment/ConversationFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lio/rong/imkit/R$string;->rc_real_time_exit_notification:I

    invoke-virtual {p0, v1}, Lio/rong/imkit/fragment/ConversationFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget v2, Lio/rong/imkit/R$string;->rc_action_bar_ok:I

    invoke-virtual {p0, v2}, Lio/rong/imkit/fragment/ConversationFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lio/rong/imkit/utilities/PromptPopupDialog;->newInstance(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/utilities/PromptPopupDialog;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/fragment/ConversationFragment$22;

    invoke-direct {v1, p0, p1}, Lio/rong/imkit/fragment/ConversationFragment$22;-><init>(Lio/rong/imkit/fragment/ConversationFragment;Landroid/app/Activity;)V

    .line 1305
    invoke-virtual {v0, v1}, Lio/rong/imkit/utilities/PromptPopupDialog;->setPromptButtonClickedListener(Lio/rong/imkit/utilities/PromptPopupDialog$OnPromptButtonClickedListener;)Lio/rong/imkit/utilities/PromptPopupDialog;

    move-result-object p1

    .line 1310
    invoke-virtual {p1}, Lio/rong/imkit/utilities/PromptPopupDialog;->show()V

    return-void
.end method

.method protected updatePublicServiceMenu(Lio/rong/imlib/model/PublicServiceProfile;)V
    .locals 5

    .line 880
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 881
    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getMenu()Lio/rong/imlib/model/PublicServiceMenu;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 882
    invoke-virtual {v1}, Lio/rong/imlib/model/PublicServiceMenu;->getMenuItems()Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_3

    .line 883
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    if-eqz v2, :cond_3

    .line 884
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mPublicServiceProfile:Lio/rong/imlib/model/PublicServiceProfile;

    .line 885
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/PublicServiceMenuItem;

    .line 886
    new-instance v2, Lio/rong/imkit/InputMenu;

    invoke-direct {v2}, Lio/rong/imkit/InputMenu;-><init>()V

    .line 887
    invoke-virtual {v1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imkit/InputMenu;->title:Ljava/lang/String;

    .line 888
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lio/rong/imkit/InputMenu;->subMenuList:Ljava/util/List;

    .line 889
    invoke-virtual {v1}, Lio/rong/imlib/model/PublicServiceMenuItem;->getSubMenuItems()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/rong/imlib/model/PublicServiceMenuItem;

    .line 890
    iget-object v4, v2, Lio/rong/imkit/InputMenu;->subMenuList:Ljava/util/List;

    invoke-virtual {v3}, Lio/rong/imlib/model/PublicServiceMenuItem;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 892
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 894
    :cond_2
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationFragment;->mRongExtension:Lio/rong/imkit/RongExtension;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lio/rong/imkit/RongExtension;->setInputMenu(Ljava/util/List;Z)V

    :cond_3
    return-void
.end method
