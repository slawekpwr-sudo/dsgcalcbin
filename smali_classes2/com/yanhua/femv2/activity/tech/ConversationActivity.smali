.class public Lcom/yanhua/femv2/activity/tech/ConversationActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "ConversationActivity.java"


# static fields
.field public static final PRIVATE_GROUP_BASE_SFAQ:I = 0x5f5e100

.field public static final PRIVATE_GROUP_BASE_TFAQ:I = 0xbebc200

.field public static final REQ_CODE_SELECT_MEMBER:I = 0x1

.field public static final RESEND_SELECT_OBJ:I = 0x20

.field public static final SALESMEN_AVATAR_PNG:Ljava/lang/String; = "salesmenAvatar.png"

.field private static final TAG:Ljava/lang/String;

.field public static final TECHNICIAN_AVATAR_PNG:Ljava/lang/String; = "technicianAvatar.png"

.field public static final TRANS_LANG_FROM_MSG:I = 0x10

.field public static final TRANS_LANG_FROM_PLUGIN:I = 0x11

.field private static mTargetId:Ljava/lang/String;


# instance fields
.field private fragment:Lcom/yanhua/femv2/fragment/RongConversationFragment;

.field group_event_tv:Landroid/widget/TextView;

.field private isNotify:Z

.field private isPrivateGroup:Z

.field private isSyning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isWaitSyn:Ljava/util/concurrent/atomic/AtomicBoolean;

.field mBackImg:Landroid/widget/ImageView;

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mDlg:Landroid/app/Dialog;

.field mGroupImg:Landroid/widget/ImageView;

.field mTitleTv:Landroid/widget/TextView;

.field private msgContent:Lio/rong/imlib/model/MessageContent;

.field private resendContent:Ljava/lang/String;

.field private final synLock:Ljava/lang/Object;

.field private title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 81
    const-class v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 80
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 112
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isPrivateGroup:Z

    .line 114
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isNotify:Z

    .line 115
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isSyning:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 116
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isWaitSyn:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 117
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->synLock:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 80
    sget-object v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 80
    sget-object v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/activity/tech/ConversationActivity;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->enterFragment(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->title:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->endSyn()V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->addMember()V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->removeGroup()V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->exitGroup()V

    return-void
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Ljava/lang/Object;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->synLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isNotify:Z

    return p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->startGroupSettingActivity()V

    return-void
.end method

.method private addMember()V
    .locals 4

    .line 429
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/tech/ServiceMemberListActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 430
    sget-object v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    const-string v3, "member_type"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 434
    invoke-virtual {p0, v0, v2}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private dismissLoadingDlg()V
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mDlg:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 250
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mDlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private endSyn()V
    .locals 2

    .line 334
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isSyning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 335
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->dismissLoadingDlg()V

    .line 336
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isWaitSyn:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 337
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isNotify:Z

    .line 338
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->synLock:Ljava/lang/Object;

    monitor-enter v0

    .line 339
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->synLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 340
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method private enterFragment(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    .line 563
    new-instance v0, Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-direct {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->fragment:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    .line 565
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rong://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "conversation"

    .line 566
    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    const-string v0, "targetId"

    .line 567
    invoke-virtual {p1, v0, p2}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object p1

    .line 569
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->fragment:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->setUri(Landroid/net/Uri;)V

    .line 571
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object p1

    .line 573
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->fragment:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    const v0, 0x7f0903dd

    invoke-virtual {p1, v0, p2}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 574
    invoke-virtual {p1}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private exitGroup()V
    .locals 4

    .line 438
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 439
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->finish()V

    .line 440
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v2, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lio/rong/imkit/RongIM;->removeConversation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    return-void
.end method

.method private getIntentData(Landroid/content/Intent;)V
    .locals 4

    .line 514
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    const-string v1, "targetId"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    .line 515
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    .line 516
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/rong/imlib/model/Conversation$ConversationType;->valueOf(Ljava/lang/String;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 517
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v1, :cond_2

    .line 518
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongExtensionManager;->getExtensionModules()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 521
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imkit/IExtensionModule;

    .line 522
    instance-of v3, v2, Lio/rong/imkit/DefaultExtensionModule;

    if-eqz v3, :cond_0

    move-object v1, v2

    :cond_1
    if-eqz v1, :cond_4

    .line 528
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongExtensionManager;->unregisterExtensionModule(Lio/rong/imkit/IExtensionModule;)V

    .line 529
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/rongcloud/module/ExtensionModule;

    invoke-direct {v1}, Lcom/yanhua/femv2/rongcloud/module/ExtensionModule;-><init>()V

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongExtensionManager;->registerExtensionModule(Lio/rong/imkit/IExtensionModule;)V

    goto :goto_1

    .line 532
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v1, :cond_4

    .line 533
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/RongExtensionManager;->getExtensionModules()Ljava/util/List;

    move-result-object v0

    .line 534
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/IExtensionModule;

    .line 535
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lio/rong/imkit/RongExtensionManager;->unregisterExtensionModule(Lio/rong/imkit/IExtensionModule;)V

    goto :goto_0

    .line 538
    :cond_3
    invoke-static {}, Lio/rong/imkit/RongExtensionManager;->getInstance()Lio/rong/imkit/RongExtensionManager;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/rongcloud/module/ExtensionModule;

    invoke-direct {v1}, Lcom/yanhua/femv2/rongcloud/module/ExtensionModule;-><init>()V

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongExtensionManager;->registerExtensionModule(Lio/rong/imkit/IExtensionModule;)V

    .line 541
    :cond_4
    :goto_1
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    const-string v0, "title"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->title:Ljava/lang/String;

    .line 543
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p1

    .line 544
    new-instance v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$11;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$11;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    const-wide/16 v1, 0x64

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, v0, v1, v2, v3}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method private initView()V
    .locals 6

    .line 257
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_0

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 258
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mGroupImg:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 260
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mGroupImg:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    const v0, 0x7f0904ae

    .line 262
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTitleTv:Landroid/widget/TextView;

    .line 263
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTitleTv:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->title:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isPrivateGroup:Z

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 266
    sget-object v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    const-string v4, "1"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v4, 0x2

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_1

    :cond_1
    const/4 v0, 0x3

    .line 267
    :goto_1
    new-instance v5, Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    invoke-static {v0, v3, v3, v4, v5}, Lcom/yanhua/femv2/model/tech/UserInfoManager;->getManagerList(IZZILcom/yanhua/femv2/model/tech/UserInfoManager$Callback;)V

    .line 288
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->group_event_tv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 289
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mGroupImg:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 290
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->group_event_tv:Landroid/widget/TextView;

    const v2, 0x7f10023b

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 292
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    sget-object v2, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    .line 294
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$5;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 313
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->group_event_tv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 314
    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isSyning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_3

    .line 315
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isSyning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 318
    sget-object v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity$6;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$6;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synGroupInfo(ILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    :cond_3
    :goto_2
    return-void
.end method

.method private removeGroup()V
    .locals 10

    .line 444
    sget-object v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    .line 445
    new-instance v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$9;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    .line 475
    new-instance v9, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;

    sget-object v3, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->title:Ljava/lang/String;

    .line 476
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 477
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getNickName()Ljava/lang/String;

    move-result-object v7

    .line 478
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getAvatar()Ljava/lang/String;

    move-result-object v8

    const-string v5, ""

    move-object v2, v9

    invoke-direct/range {v2 .. v8}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v0, :cond_0

    const-string v2, "CMD_SERVICE_CLOSE_BY_CUSTOM"

    goto :goto_0

    :cond_0
    const-string v2, "CMD_SERVICE_CLOSE_BY_SERVER"

    .line 481
    :goto_0
    invoke-virtual {v9}, Lcom/yanhua/femv2/rongcloud/module/PrivateGroupInfo;->toJsonString()Ljava/lang/String;

    move-result-object v3

    .line 479
    invoke-static {v2, v3}, Lio/rong/message/CommandMessage;->obtain(Ljava/lang/String;Ljava/lang/String;)Lio/rong/message/CommandMessage;

    move-result-object v2

    .line 482
    sget-object v3, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v3, v4, v2}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v2

    .line 483
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v3

    new-instance v4, Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;

    invoke-direct {v4, p0, v0, v1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$10;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;ZLcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    const/4 v0, 0x0

    invoke-virtual {v3, v2, v0, v0, v4}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method private resendMsg(Lio/rong/imlib/model/Message;)V
    .locals 3

    .line 222
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v2, v1}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method private showLoadingDlg()V
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mDlg:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 245
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mDlg:Landroid/app/Dialog;

    .line 246
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mDlg:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private startGroupSettingActivity()V
    .locals 3

    .line 423
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 424
    sget-object v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    const-string v2, "group_id_key"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 425
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 579
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public getInputView()Landroid/view/View;
    .locals 1

    .line 507
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->fragment:Lcom/yanhua/femv2/fragment/RongConversationFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/RongConversationFragment;->getInputView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getMsgContent()Lio/rong/imlib/model/MessageContent;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->msgContent:Lio/rong/imlib/model/MessageContent;

    return-object v0
.end method

.method public getResendContent()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->resendContent:Ljava/lang/String;

    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const/4 v0, -0x1

    if-ne v0, p2, :cond_3

    const/16 v0, 0x10

    if-ne v0, p1, :cond_0

    if-eqz p3, :cond_3

    const-string v0, "trans_arg_msg"

    .line 156
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "trans_arg_tag_id"

    .line 157
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 158
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 159
    invoke-static {v0}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object v0

    .line 160
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {v1, v2, v0}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 161
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/tech/ConversationActivity$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v3, v2}, Lio/rong/imkit/RongIM;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    if-ne v0, p1, :cond_1

    if-eqz p3, :cond_3

    .line 185
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "select_user_id"

    .line 186
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 187
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 188
    sget-object v1, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->mTargetId:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->title:Ljava/lang/String;

    new-instance v3, Lcom/yanhua/femv2/activity/tech/ConversationActivity$2;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    invoke-static {v1, v2, v0, v3}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->joinGroup(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V

    goto :goto_1

    :cond_1
    const/16 v0, 0x20

    if-ne v0, p1, :cond_3

    if-eqz p3, :cond_3

    const-string v0, "select_id_key"

    .line 204
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "select_conversation_type_key"

    .line 206
    invoke-virtual {p3, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_2

    .line 211
    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    goto :goto_0

    .line 212
    :cond_2
    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 213
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getMsgContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object v0

    .line 214
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->resendMsg(Lio/rong/imlib/model/Message;)V

    .line 218
    :cond_3
    :goto_1
    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 390
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0901a0

    if-eq p1, v0, :cond_1

    const v0, 0x7f0904c1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 392
    :cond_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 393
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->finish()V

    goto :goto_0

    .line 396
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isSyning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 397
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->showLoadingDlg()V

    const/4 p1, 0x0

    .line 398
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isNotify:Z

    .line 399
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->isWaitSyn:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 400
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/tech/ConversationActivity$8;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$8;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 416
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->startGroupSettingActivity()V

    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 141
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c006e

    .line 142
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->setContentView(I)V

    .line 143
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 144
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getIntentData(Landroid/content/Intent;)V

    .line 145
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    .line 147
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 148
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->initView()V

    return-void
.end method

.method public onGroupEventTv(Landroid/view/View;)V
    .locals 9

    .line 345
    new-instance p1, Lcom/yanhua/femv2/support/MyPopupMenuView;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/support/MyPopupMenuView;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41800000    # 16.0f

    .line 346
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOptionMenuTextSize(F)V

    .line 347
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const v1, 0x7f1001f3

    .line 349
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f1000c8

    .line 350
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f1000a4

    .line 351
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 353
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/LoginInfo;->isUser()Z

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_0

    new-array v4, v5, [Ljava/lang/String;

    aput-object v2, v4, v6

    aput-object v3, v4, v7

    goto :goto_0

    :cond_0
    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    aput-object v1, v4, v6

    aput-object v2, v4, v7

    aput-object v3, v4, v5

    .line 359
    :goto_0
    array-length v3, v4

    :goto_1
    if-ge v6, v3, :cond_1

    aget-object v5, v4, v6

    .line 360
    new-instance v8, Lme/kareluo/ui/OptionMenu;

    invoke-direct {v8, v5}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 362
    :cond_1
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setMenuItems(Ljava/util/List;)V

    .line 363
    invoke-virtual {p1, v7}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOrientation(I)V

    const v3, 0x7f09019f

    .line 364
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/support/MyPopupMenuView;->show(Landroid/view/View;)V

    .line 365
    new-instance v3, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/yanhua/femv2/activity/tech/ConversationActivity$7;-><init>(Lcom/yanhua/femv2/activity/tech/ConversationActivity;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOnMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V

    return-void
.end method

.method public setMsgContent(Lio/rong/imlib/model/MessageContent;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->msgContent:Lio/rong/imlib/model/MessageContent;

    return-void
.end method

.method public setResendContent(Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ConversationActivity;->resendContent:Ljava/lang/String;

    return-void
.end method
