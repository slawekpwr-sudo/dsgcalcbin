.class public Lio/rong/imlib/cs/CustomServiceManager;
.super Ljava/lang/Object;
.source "CustomServiceManager.java"

# interfaces
.implements Lio/rong/imlib/ModuleManager$MessageRouter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/cs/CustomServiceManager$OnHumanEvaluateListener;,
        Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;,
        Lio/rong/imlib/cs/CustomServiceManager$SingletonHolder;,
        Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static sIns:Lio/rong/imlib/cs/CustomServiceManager;


# instance fields
.field private csMessages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lio/rong/imlib/model/MessageContent;",
            ">;>;"
        }
    .end annotation
.end field

.field private customServiceCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;",
            ">;"
        }
    .end annotation
.end field

.field private failureStr:Ljava/lang/String;

.field private libStub:Lio/rong/imlib/IHandler;

.field private mInitialized:Z

.field private mainHandler:Landroid/os/Handler;

.field private onHumanEvaluateListener:Lio/rong/imlib/cs/CustomServiceManager$OnHumanEvaluateListener;

.field private onReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

.field private quitStr:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    const-class v0, Lio/rong/imlib/cs/CustomServiceManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 62
    iput-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->failureStr:Ljava/lang/String;

    .line 63
    iput-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->quitStr:Ljava/lang/String;

    .line 81
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    .line 82
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    .line 83
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 84
    iput-boolean v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->mInitialized:Z

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imlib/cs/CustomServiceManager$1;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lio/rong/imlib/cs/CustomServiceManager;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lio/rong/imlib/cs/CustomServiceManager;)Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imlib/cs/CustomServiceManager;->failureStr:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imlib/cs/CustomServiceManager;)Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imlib/cs/CustomServiceManager;->onReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imlib/cs/CustomServiceManager;)Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imlib/cs/CustomServiceManager;->quitStr:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lio/rong/imlib/cs/CustomServiceManager;)Ljava/util/HashMap;
    .locals 0

    .line 53
    iget-object p0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    .line 53
    sget-object v0, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static getInstance()Lio/rong/imlib/cs/CustomServiceManager;
    .locals 1

    .line 465
    sget-object v0, Lio/rong/imlib/cs/CustomServiceManager$SingletonHolder;->sIns:Lio/rong/imlib/cs/CustomServiceManager;

    return-object v0
.end method

.method private registerMsg(Lio/rong/imlib/IHandler;)V
    .locals 3

    .line 117
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 118
    const-class v2, Lio/rong/imlib/MessageTag;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/MessageTag;

    invoke-interface {v2}, Lio/rong/imlib/MessageTag;->value()Ljava/lang/String;

    move-result-object v2

    .line 119
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lio/rong/imlib/IHandler;->registerMessageType(Ljava/lang/String;)V

    .line 120
    invoke-interface {p1, v2}, Lio/rong/imlib/IHandler;->registerCmdMsgType(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 123
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 124
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 125
    invoke-virtual {p1, v1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 126
    sget-object p1, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception : \n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method


# virtual methods
.method public evaluateCustomService(Ljava/lang/String;ILio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 668
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 669
    sget-object p1, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    const-string p2, "evaluateCustomService kefuId should not be null!"

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 672
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 673
    sget-object p2, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "evaluateCustomService "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not started yet!"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 676
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    .line 678
    iget-boolean v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->showResolveStatus:Z

    if-nez v1, :cond_2

    const/4 p3, -0x1

    goto :goto_0

    .line 681
    :cond_2
    invoke-virtual {p3}, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->getValue()I

    move-result p3

    .line 683
    :goto_0
    new-instance v1, Lio/rong/message/CSEvaluateMessage$Builder;

    invoke-direct {v1}, Lio/rong/message/CSEvaluateMessage$Builder;-><init>()V

    .line 684
    invoke-static {p5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object p5, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->sid:Ljava/lang/String;

    :cond_3
    invoke-virtual {v1, p5}, Lio/rong/message/CSEvaluateMessage$Builder;->sid(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p5

    iget-object v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->pid:Ljava/lang/String;

    .line 685
    invoke-virtual {p5, v1}, Lio/rong/message/CSEvaluateMessage$Builder;->pid(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p5

    iget-object v0, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->uid:Ljava/lang/String;

    .line 686
    invoke-virtual {p5, v0}, Lio/rong/message/CSEvaluateMessage$Builder;->uid(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p5

    .line 687
    invoke-virtual {p5, p2}, Lio/rong/message/CSEvaluateMessage$Builder;->source(I)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 688
    invoke-virtual {p2, p3}, Lio/rong/message/CSEvaluateMessage$Builder;->setSolveStatus(I)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 689
    invoke-virtual {p2, p4}, Lio/rong/message/CSEvaluateMessage$Builder;->suggest(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    sget-object p3, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->EVALUATE_HUMAN:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    .line 690
    invoke-virtual {p3}, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->getValue()I

    move-result p3

    invoke-virtual {p2, p3}, Lio/rong/message/CSEvaluateMessage$Builder;->type(I)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 691
    invoke-virtual {p2}, Lio/rong/message/CSEvaluateMessage$Builder;->build()Lio/rong/message/CSEvaluateMessage;

    move-result-object v3

    .line 692
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lio/rong/imlib/cs/CustomServiceManager$21;

    invoke-direct {v6, p0}, Lio/rong/imlib/cs/CustomServiceManager$21;-><init>(Lio/rong/imlib/cs/CustomServiceManager;)V

    move-object v2, p1

    invoke-virtual/range {v0 .. v6}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method public evaluateCustomService(Ljava/lang/String;ILio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 725
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 726
    sget-object p1, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    const-string p2, "evaluateCustomService kefuId should not be null!"

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 729
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 730
    sget-object p2, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "evaluateCustomService "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not started yet!"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 733
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    .line 735
    new-instance v1, Lio/rong/message/CSEvaluateMessage$Builder;

    invoke-direct {v1}, Lio/rong/message/CSEvaluateMessage$Builder;-><init>()V

    .line 737
    iget-object v2, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    sget-object v3, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN:Lio/rong/imlib/model/CustomServiceMode;

    if-eq v2, v3, :cond_3

    iget-object v2, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    sget-object v3, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN_FIRST:Lio/rong/imlib/model/CustomServiceMode;

    if-ne v2, v3, :cond_2

    goto :goto_0

    .line 741
    :cond_2
    sget-object v2, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->EVALUATE_ROBOT:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    goto :goto_1

    .line 739
    :cond_3
    :goto_0
    sget-object v2, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->EVALUATE_HUMAN:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    .line 744
    :goto_1
    iget-boolean v3, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->showResolveStatus:Z

    if-nez v3, :cond_4

    const/4 p3, -0x1

    goto :goto_2

    .line 747
    :cond_4
    invoke-virtual {p3}, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->getValue()I

    move-result p3

    .line 749
    :goto_2
    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object p6, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->sid:Ljava/lang/String;

    :cond_5
    invoke-virtual {v1, p6}, Lio/rong/message/CSEvaluateMessage$Builder;->sid(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p6

    iget-object v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->pid:Ljava/lang/String;

    .line 750
    invoke-virtual {p6, v1}, Lio/rong/message/CSEvaluateMessage$Builder;->pid(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p6

    iget-object v0, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->uid:Ljava/lang/String;

    .line 751
    invoke-virtual {p6, v0}, Lio/rong/message/CSEvaluateMessage$Builder;->uid(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p6

    .line 752
    invoke-virtual {p6, p2}, Lio/rong/message/CSEvaluateMessage$Builder;->source(I)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 753
    invoke-virtual {p2, p3}, Lio/rong/message/CSEvaluateMessage$Builder;->setSolveStatus(I)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 754
    invoke-virtual {p2, p4}, Lio/rong/message/CSEvaluateMessage$Builder;->tablets(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 755
    invoke-virtual {p2, p5}, Lio/rong/message/CSEvaluateMessage$Builder;->suggest(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 756
    invoke-virtual {v2}, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->getValue()I

    move-result p3

    invoke-virtual {p2, p3}, Lio/rong/message/CSEvaluateMessage$Builder;->type(I)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 757
    invoke-virtual {p2, p7}, Lio/rong/message/CSEvaluateMessage$Builder;->extra(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 758
    invoke-virtual {p2}, Lio/rong/message/CSEvaluateMessage$Builder;->build()Lio/rong/message/CSEvaluateMessage;

    move-result-object v3

    .line 759
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lio/rong/imlib/cs/CustomServiceManager$22;

    invoke-direct {v6, p0}, Lio/rong/imlib/cs/CustomServiceManager$22;-><init>(Lio/rong/imlib/cs/CustomServiceManager;)V

    move-object v2, p1

    invoke-virtual/range {v0 .. v6}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method public evaluateCustomService(Ljava/lang/String;ZLjava/lang/String;)V
    .locals 7

    .line 616
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 617
    sget-object p1, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    const-string p2, "evaluateCustomService kefuId should not be null!"

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 620
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 621
    sget-object p2, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "evaluateCustomService "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not started yet!"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 624
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    .line 625
    new-instance v1, Lio/rong/message/CSEvaluateMessage$Builder;

    invoke-direct {v1}, Lio/rong/message/CSEvaluateMessage$Builder;-><init>()V

    .line 627
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object p3, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->sid:Ljava/lang/String;

    :cond_2
    invoke-virtual {v1, p3}, Lio/rong/message/CSEvaluateMessage$Builder;->sid(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p3

    iget-object v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->pid:Ljava/lang/String;

    .line 628
    invoke-virtual {p3, v1}, Lio/rong/message/CSEvaluateMessage$Builder;->pid(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p3

    iget-object v0, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->uid:Ljava/lang/String;

    .line 629
    invoke-virtual {p3, v0}, Lio/rong/message/CSEvaluateMessage$Builder;->uid(Ljava/lang/String;)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p3

    sget-object v0, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->EVALUATE_ROBOT:Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;

    .line 630
    invoke-virtual {v0}, Lio/rong/imlib/cs/CustomServiceManager$EvaluateType;->getValue()I

    move-result v0

    invoke-virtual {p3, v0}, Lio/rong/message/CSEvaluateMessage$Builder;->type(I)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p3

    if-eqz p2, :cond_3

    sget-object p2, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->RESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    goto :goto_0

    .line 631
    :cond_3
    sget-object p2, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->UNRESOLVED:Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;

    :goto_0
    invoke-virtual {p2}, Lio/rong/imlib/CustomServiceConfig$CSEvaSolveStatus;->getValue()I

    move-result p2

    invoke-virtual {p3, p2}, Lio/rong/message/CSEvaluateMessage$Builder;->setSolveStatus(I)Lio/rong/message/CSEvaluateMessage$Builder;

    move-result-object p2

    .line 632
    invoke-virtual {p2}, Lio/rong/message/CSEvaluateMessage$Builder;->build()Lio/rong/message/CSEvaluateMessage;

    move-result-object v3

    .line 633
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lio/rong/imlib/cs/CustomServiceManager$20;

    invoke-direct {v6, p0}, Lio/rong/imlib/cs/CustomServiceManager$20;-><init>(Lio/rong/imlib/cs/CustomServiceManager;)V

    move-object v2, p1

    invoke-virtual/range {v0 .. v6}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method public init(Landroid/content/Context;Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;Lio/rong/imlib/IHandler;)V
    .locals 4

    const-string v0, "string"

    .line 88
    sget-object v1, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "init "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lio/rong/imlib/cs/CustomServiceManager;->mInitialized:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-boolean v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->mInitialized:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 90
    iput-boolean v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->mInitialized:Z

    .line 91
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSHandShakeMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSHandShakeResponseMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSChangeModeMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSChangeModeResponseMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSSuspendMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSTerminateMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSEvaluateMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSUpdateMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSPullEvaluateMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSPullLeaveMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    const-class v2, Lio/rong/message/CSLeaveMessage;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    iput-object p2, p0, Lio/rong/imlib/cs/CustomServiceManager;->onReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    .line 104
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "rc_init_failed"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lio/rong/imlib/cs/CustomServiceManager;->failureStr:Ljava/lang/String;

    .line 105
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "rc_quit_custom_service"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, v0, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imlib/cs/CustomServiceManager;->quitStr:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 107
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 109
    :goto_0
    invoke-static {p0}, Lio/rong/imlib/ModuleManager;->addMessageRouter(Lio/rong/imlib/ModuleManager$MessageRouter;)V

    .line 111
    :cond_0
    iput-object p3, p0, Lio/rong/imlib/cs/CustomServiceManager;->libStub:Lio/rong/imlib/IHandler;

    .line 112
    invoke-direct {p0, p3}, Lio/rong/imlib/cs/CustomServiceManager;->registerMsg(Lio/rong/imlib/IHandler;)V

    return-void
.end method

.method public leaveMessageToCustomService(Ljava/lang/String;Ljava/util/Map;Lio/rong/imlib/RongIMClient$OperationCallback;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lio/rong/imlib/RongIMClient$OperationCallback;",
            ")V"
        }
    .end annotation

    .line 785
    new-instance v3, Lio/rong/message/CSLeaveMessage;

    invoke-direct {v3}, Lio/rong/message/CSLeaveMessage;-><init>()V

    .line 786
    invoke-virtual {v3, p2}, Lio/rong/message/CSLeaveMessage;->setDataSet(Ljava/util/Map;)V

    .line 787
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v6, Lio/rong/imlib/cs/CustomServiceManager$23;

    invoke-direct {v6, p0, p3}, Lio/rong/imlib/cs/CustomServiceManager$23;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/RongIMClient$OperationCallback;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, p1

    invoke-virtual/range {v0 .. v6}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method public onReceived(Lio/rong/imlib/model/Message;IZI)Z
    .locals 16

    move-object/from16 v1, p0

    const-string v0, "isQuestionFlag"

    const-string v2, "evaluation"

    .line 132
    iget-object v3, v1, Lio/rong/imlib/cs/CustomServiceManager;->csMessages:Ljava/util/List;

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    .line 134
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    instance-of v4, v4, Lio/rong/message/CSHandShakeResponseMessage;

    const-string v5, "1"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v4, :cond_10

    .line 135
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/CSHandShakeResponseMessage;

    .line 136
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getCode()I

    move-result v2

    .line 137
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getMsg()Ljava/lang/String;

    move-result-object v3

    .line 138
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v13

    .line 139
    iget-object v4, v1, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v4, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    if-eqz v4, :cond_f

    .line 141
    iget-wide v10, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v12, v10, v6

    if-eqz v12, :cond_f

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v6

    iget-wide v10, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v12, v6, v10

    if-gez v12, :cond_0

    goto/16 :goto_7

    :cond_0
    if-nez v2, :cond_1

    .line 145
    iget-object v6, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    if-eqz v6, :cond_1

    .line 146
    iget-object v0, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v5, Lio/rong/imlib/cs/CustomServiceManager$1;

    invoke-direct {v5, v1, v4, v2, v3}, Lio/rong/imlib/cs/CustomServiceManager$1;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;ILjava/lang/String;)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v9

    .line 157
    :cond_1
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getMode()Lio/rong/imlib/model/CustomServiceMode;

    move-result-object v2

    iput-object v2, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    .line 158
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getSid()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->sid:Ljava/lang/String;

    .line 159
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getUid()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->uid:Ljava/lang/String;

    .line 160
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getPid()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->pid:Ljava/lang/String;

    .line 161
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getGroupList()Ljava/util/ArrayList;

    move-result-object v2

    iput-object v2, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->groupList:Ljava/util/ArrayList;

    .line 162
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->isReportResolveStatus()Z

    move-result v2

    iput-boolean v2, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->showResolveStatus:Z

    .line 164
    iget-object v2, v1, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v2, v13, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    iget-object v2, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    if-eqz v2, :cond_9

    .line 166
    new-instance v2, Lio/rong/imlib/CustomServiceConfig;

    invoke-direct {v2}, Lio/rong/imlib/CustomServiceConfig;-><init>()V

    .line 167
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getCompanyName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->companyName:Ljava/lang/String;

    .line 168
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->isBlack()Z

    move-result v3

    iput-boolean v3, v2, Lio/rong/imlib/CustomServiceConfig;->isBlack:Z

    .line 169
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getMsg()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->msg:Ljava/lang/String;

    .line 170
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getCompanyIcon()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->companyIcon:Ljava/lang/String;

    .line 171
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getRobotSessionNoEva()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 172
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getRobotSessionNoEva()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    :goto_0
    iput-boolean v3, v2, Lio/rong/imlib/CustomServiceConfig;->robotSessionNoEva:Z

    .line 173
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getHumanEvaluateList()Ljava/util/ArrayList;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->humanEvaluateList:Ljava/util/ArrayList;

    .line 174
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getUserTipTime()I

    move-result v3

    iput v3, v2, Lio/rong/imlib/CustomServiceConfig;->userTipTime:I

    .line 175
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getUserTipWord()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->userTipWord:Ljava/lang/String;

    .line 176
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getAdminTipTime()I

    move-result v3

    iput v3, v2, Lio/rong/imlib/CustomServiceConfig;->adminTipTime:I

    .line 177
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getAdminTipWord()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->adminTipWord:Ljava/lang/String;

    .line 178
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->isDisableLocation()Z

    move-result v3

    iput-boolean v3, v2, Lio/rong/imlib/CustomServiceConfig;->isDisableLocation:Z

    .line 179
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->isSuspendWhenQuit()I

    move-result v3

    invoke-static {v3}, Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;->valueOf(I)Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->quitSuspendType:Lio/rong/imlib/CustomServiceConfig$CSQuitSuspendType;

    .line 180
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getEvaType()I

    move-result v3

    if-nez v3, :cond_3

    sget-object v3, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->EVA_SEPARATELY:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    goto :goto_1

    :cond_3
    sget-object v3, Lio/rong/imlib/CustomServiceConfig$CSEvaType;->EVA_UNIFIED:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    :goto_1
    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->evaluateType:Lio/rong/imlib/CustomServiceConfig$CSEvaType;

    .line 181
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getEntryPoint()I

    move-result v3

    invoke-static {v3}, Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;->valueOf(I)Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->evaEntryPoint:Lio/rong/imlib/CustomServiceConfig$CSEvaEntryPoint;

    .line 182
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->isReportResolveStatus()Z

    move-result v3

    iput-boolean v3, v2, Lio/rong/imlib/CustomServiceConfig;->isReportResolveStatus:Z

    .line 183
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getLeaveMessageConfigType()I

    move-result v3

    if-nez v3, :cond_4

    sget-object v3, Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;->NATIVE:Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;

    goto :goto_2

    :cond_4
    sget-object v3, Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;->WEB:Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;

    :goto_2
    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->leaveMessageConfigType:Lio/rong/imlib/CustomServiceConfig$CSLeaveMessageType;

    .line 184
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getLeaveMessageWebUrl()Landroid/net/Uri;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->uri:Landroid/net/Uri;

    .line 185
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getLeaveMessageNativeInfo()Ljava/util/ArrayList;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->leaveMessageNativeInfo:Ljava/util/ArrayList;

    .line 187
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getAnnounceMsgFlag()I

    move-result v3

    if-ne v3, v9, :cond_5

    const/4 v3, 0x1

    goto :goto_3

    :cond_5
    const/4 v3, 0x0

    :goto_3
    const-string v5, ""

    if-eqz v3, :cond_6

    .line 189
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getAnnounceMsg()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->announceMsg:Ljava/lang/String;

    goto :goto_4

    .line 191
    :cond_6
    iput-object v5, v2, Lio/rong/imlib/CustomServiceConfig;->announceMsg:Ljava/lang/String;

    .line 194
    :goto_4
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getAnnounceClickFlag()I

    move-result v3

    if-ne v3, v9, :cond_7

    const/4 v8, 0x1

    :cond_7
    if-eqz v8, :cond_8

    .line 196
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getAnnounceClickUrl()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/CustomServiceConfig;->announceClickUrl:Ljava/lang/String;

    goto :goto_5

    .line 198
    :cond_8
    iput-object v5, v2, Lio/rong/imlib/CustomServiceConfig;->announceClickUrl:Ljava/lang/String;

    .line 201
    :goto_5
    iget-object v3, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v5, Lio/rong/imlib/cs/CustomServiceManager$2;

    invoke-direct {v5, v1, v4, v2}, Lio/rong/imlib/cs/CustomServiceManager$2;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;Lio/rong/imlib/CustomServiceConfig;)V

    invoke-virtual {v3, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 212
    :cond_9
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getRobotLogo()Ljava/lang/String;

    move-result-object v2

    .line 213
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getRobotName()Ljava/lang/String;

    move-result-object v3

    .line 214
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getRobotHelloWord()Ljava/lang/String;

    move-result-object v5

    .line 215
    iput-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->welcome:Ljava/lang/String;

    .line 216
    iput-object v3, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->name:Ljava/lang/String;

    .line 217
    iput-object v2, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->portrait:Ljava/lang/String;

    .line 218
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getMode()Lio/rong/imlib/model/CustomServiceMode;

    move-result-object v6

    sget-object v7, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_ROBOT:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v6, v7}, Lio/rong/imlib/model/CustomServiceMode;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_c

    .line 219
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->getMode()Lio/rong/imlib/model/CustomServiceMode;

    move-result-object v6

    sget-object v7, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_ROBOT_FIRST:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v6, v7}, Lio/rong/imlib/model/CustomServiceMode;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    goto :goto_6

    .line 249
    :cond_a
    invoke-virtual {v0}, Lio/rong/message/CSHandShakeResponseMessage;->isRequiredChangMode()Z

    move-result v2

    if-eqz v2, :cond_b

    .line 250
    invoke-virtual {v1, v13}, Lio/rong/imlib/cs/CustomServiceManager;->switchToHumanMode(Ljava/lang/String;)V

    goto :goto_7

    .line 252
    :cond_b
    iget-object v2, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lio/rong/imlib/cs/CustomServiceManager$5;

    invoke-direct {v3, v1, v4, v0}, Lio/rong/imlib/cs/CustomServiceManager$5;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;Lio/rong/message/CSHandShakeResponseMessage;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_7

    .line 220
    :cond_c
    :goto_6
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_e

    .line 221
    invoke-static {v5}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object v14

    if-eqz v2, :cond_d

    .line 223
    new-instance v5, Lio/rong/imlib/model/UserInfo;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v5, v13, v3, v2}, Lio/rong/imlib/model/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v14, v5}, Lio/rong/message/TextMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 225
    :cond_d
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v15, Lio/rong/imlib/cs/CustomServiceManager$3;

    invoke-direct {v15, v1}, Lio/rong/imlib/cs/CustomServiceManager$3;-><init>(Lio/rong/imlib/cs/CustomServiceManager;)V

    move-object v12, v13

    invoke-virtual/range {v10 .. v15}, Lio/rong/imlib/RongIMClient;->insertMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    .line 238
    :cond_e
    iget-object v2, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    if-eqz v2, :cond_f

    .line 239
    iget-object v2, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lio/rong/imlib/cs/CustomServiceManager$4;

    invoke-direct {v3, v1, v4, v0}, Lio/rong/imlib/cs/CustomServiceManager$4;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;Lio/rong/message/CSHandShakeResponseMessage;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_f
    :goto_7
    return v9

    .line 263
    :cond_10
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v4

    instance-of v4, v4, Lio/rong/message/CSChangeModeResponseMessage;

    const/4 v10, 0x2

    if-eqz v4, :cond_1a

    .line 264
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v3

    check-cast v3, Lio/rong/message/CSChangeModeResponseMessage;

    .line 265
    iget-object v4, v1, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    if-eqz v4, :cond_19

    .line 266
    iget-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    if-eqz v5, :cond_19

    iget-wide v11, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v5, v11, v6

    if-eqz v5, :cond_19

    .line 267
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v5

    iget-wide v11, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v7, v5, v11

    if-lez v7, :cond_19

    .line 268
    invoke-virtual {v3}, Lio/rong/message/CSChangeModeResponseMessage;->getResult()I

    move-result v5

    if-ne v5, v9, :cond_19

    .line 270
    invoke-virtual {v3}, Lio/rong/message/CSChangeModeResponseMessage;->getStatus()I

    move-result v5

    if-eq v5, v9, :cond_15

    if-eq v5, v10, :cond_12

    const/4 v6, 0x3

    if-eq v5, v6, :cond_11

    goto/16 :goto_8

    .line 326
    :cond_11
    iget-object v5, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v6, Lio/rong/imlib/cs/CustomServiceManager$10;

    invoke-direct {v6, v1, v3, v4}, Lio/rong/imlib/cs/CustomServiceManager$10;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/message/CSChangeModeResponseMessage;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_8

    .line 283
    :cond_12
    iget-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    if-eqz v5, :cond_16

    .line 284
    iget-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    sget-object v6, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v5, v6}, Lio/rong/imlib/model/CustomServiceMode;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_13

    .line 285
    sget-object v5, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_NO_SERVICE:Lio/rong/imlib/model/CustomServiceMode;

    iput-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    .line 286
    iget-object v5, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v6, Lio/rong/imlib/cs/CustomServiceManager$7;

    invoke-direct {v6, v1, v4}, Lio/rong/imlib/cs/CustomServiceManager$7;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_8

    .line 294
    :cond_13
    iget-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    sget-object v6, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN_FIRST:Lio/rong/imlib/model/CustomServiceMode;

    invoke-virtual {v5, v6}, Lio/rong/imlib/model/CustomServiceMode;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_16

    .line 295
    sget-object v5, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_ROBOT_FIRST:Lio/rong/imlib/model/CustomServiceMode;

    iput-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    .line 296
    iget-object v5, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v6, Lio/rong/imlib/cs/CustomServiceManager$8;

    invoke-direct {v6, v1, v4}, Lio/rong/imlib/cs/CustomServiceManager$8;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 304
    iget-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->welcome:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_16

    .line 305
    iget-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->welcome:Ljava/lang/String;

    invoke-static {v5}, Lio/rong/message/TextMessage;->obtain(Ljava/lang/String;)Lio/rong/message/TextMessage;

    move-result-object v14

    .line 306
    iget-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->portrait:Ljava/lang/String;

    if-eqz v5, :cond_14

    .line 307
    new-instance v5, Lio/rong/imlib/model/UserInfo;

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->name:Ljava/lang/String;

    iget-object v10, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->portrait:Ljava/lang/String;

    invoke-static {v10}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v10

    invoke-direct {v5, v6, v7, v10}, Lio/rong/imlib/model/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v14, v5}, Lio/rong/message/TextMessage;->setUserInfo(Lio/rong/imlib/model/UserInfo;)V

    .line 309
    :cond_14
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v10

    sget-object v11, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v12

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v13

    new-instance v15, Lio/rong/imlib/cs/CustomServiceManager$9;

    invoke-direct {v15, v1}, Lio/rong/imlib/cs/CustomServiceManager$9;-><init>(Lio/rong/imlib/cs/CustomServiceManager;)V

    invoke-virtual/range {v10 .. v15}, Lio/rong/imlib/RongIMClient;->insertMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto :goto_8

    .line 272
    :cond_15
    sget-object v5, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN:Lio/rong/imlib/model/CustomServiceMode;

    iput-object v5, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    .line 273
    iget-object v5, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v6, Lio/rong/imlib/cs/CustomServiceManager$6;

    invoke-direct {v6, v1, v4}, Lio/rong/imlib/cs/CustomServiceManager$6;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 340
    :cond_16
    :goto_8
    iget-object v5, v1, Lio/rong/imlib/cs/CustomServiceManager;->onHumanEvaluateListener:Lio/rong/imlib/cs/CustomServiceManager$OnHumanEvaluateListener;

    if-eqz v5, :cond_19

    invoke-virtual {v3}, Lio/rong/message/CSChangeModeResponseMessage;->getEvaluation()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_19

    const/4 v5, 0x0

    .line 343
    :try_start_0
    new-instance v6, Lorg/json/JSONObject;

    invoke-virtual {v3}, Lio/rong/message/CSChangeModeResponseMessage;->getEvaluation()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 344
    :try_start_1
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 345
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "satisfaction"

    .line 346
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_18

    if-eqz v2, :cond_18

    .line 348
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_18

    .line 349
    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 350
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18

    .line 351
    invoke-virtual {v2, v0, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v9, :cond_17

    .line 352
    iput-boolean v9, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->showResolveStatus:Z

    goto :goto_a

    .line 354
    :cond_17
    iput-boolean v8, v4, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->showResolveStatus:Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_a

    :catch_0
    move-exception v0

    goto :goto_9

    :catchall_0
    move-exception v0

    goto :goto_b

    :catch_1
    move-exception v0

    move-object v6, v5

    .line 362
    :goto_9
    :try_start_2
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 365
    :cond_18
    :goto_a
    iget-object v0, v1, Lio/rong/imlib/cs/CustomServiceManager;->onHumanEvaluateListener:Lio/rong/imlib/cs/CustomServiceManager$OnHumanEvaluateListener;

    invoke-interface {v0, v6}, Lio/rong/imlib/cs/CustomServiceManager$OnHumanEvaluateListener;->onHumanEvaluate(Lorg/json/JSONObject;)V

    goto :goto_c

    .line 363
    :goto_b
    throw v0

    :cond_19
    :goto_c
    return v9

    .line 370
    :cond_1a
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/CSTerminateMessage;

    if-eqz v0, :cond_1d

    .line 371
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/CSTerminateMessage;

    .line 372
    iget-object v2, v1, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    if-eqz v2, :cond_1c

    .line 373
    iget-object v3, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    if-eqz v3, :cond_1c

    .line 374
    invoke-virtual {v0}, Lio/rong/message/CSTerminateMessage;->getsid()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->sid:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    iget-wide v3, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v5, v3, v6

    if-eqz v5, :cond_1c

    .line 375
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v3

    iget-wide v5, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v7, v3, v5

    if-lez v7, :cond_1c

    .line 376
    invoke-virtual {v0}, Lio/rong/message/CSTerminateMessage;->getCode()I

    move-result v3

    if-nez v3, :cond_1b

    .line 377
    invoke-virtual {v0}, Lio/rong/message/CSTerminateMessage;->getMsg()Ljava/lang/String;

    move-result-object v0

    .line 378
    iget-object v3, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v4, Lio/rong/imlib/cs/CustomServiceManager$11;

    invoke-direct {v4, v1, v2, v0}, Lio/rong/imlib/cs/CustomServiceManager$11;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_d

    .line 387
    :cond_1b
    sget-object v0, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_ROBOT_FIRST:Lio/rong/imlib/model/CustomServiceMode;

    iput-object v0, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    .line 388
    iget-object v0, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lio/rong/imlib/cs/CustomServiceManager$12;

    invoke-direct {v3, v1, v2}, Lio/rong/imlib/cs/CustomServiceManager$12;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1c
    :goto_d
    return v9

    .line 399
    :cond_1d
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/CSUpdateMessage;

    if-eqz v0, :cond_23

    .line 400
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/CSUpdateMessage;

    .line 401
    iget-object v2, v1, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    if-eqz v2, :cond_22

    .line 402
    iget-wide v3, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v11, v3, v6

    if-eqz v11, :cond_22

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v3

    iget-wide v6, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v11, v3, v6

    if-lez v11, :cond_22

    .line 403
    invoke-virtual {v0}, Lio/rong/message/CSUpdateMessage;->getSid()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->sid:Ljava/lang/String;

    .line 404
    invoke-virtual {v0}, Lio/rong/message/CSUpdateMessage;->getServiceStatus()Ljava/lang/String;

    move-result-object v0

    const/4 v3, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    packed-switch v4, :pswitch_data_0

    goto :goto_e

    :pswitch_0
    const-string v4, "3"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v3, 0x2

    goto :goto_e

    :pswitch_1
    const-string v4, "2"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v3, 0x1

    goto :goto_e

    :pswitch_2
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v3, 0x0

    :cond_1e
    :goto_e
    if-eqz v3, :cond_21

    if-eq v3, v9, :cond_20

    if-eq v3, v10, :cond_1f

    goto :goto_f

    .line 426
    :cond_1f
    sget-object v0, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_NO_SERVICE:Lio/rong/imlib/model/CustomServiceMode;

    iput-object v0, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    .line 427
    iget-object v0, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lio/rong/imlib/cs/CustomServiceManager$15;

    invoke-direct {v3, v1, v2}, Lio/rong/imlib/cs/CustomServiceManager$15;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_f

    .line 416
    :cond_20
    sget-object v0, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_HUMAN:Lio/rong/imlib/model/CustomServiceMode;

    iput-object v0, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    .line 417
    iget-object v0, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lio/rong/imlib/cs/CustomServiceManager$14;

    invoke-direct {v3, v1, v2}, Lio/rong/imlib/cs/CustomServiceManager$14;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_f

    .line 406
    :cond_21
    sget-object v0, Lio/rong/imlib/model/CustomServiceMode;->CUSTOM_SERVICE_MODE_ROBOT:Lio/rong/imlib/model/CustomServiceMode;

    iput-object v0, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->mode:Lio/rong/imlib/model/CustomServiceMode;

    .line 407
    iget-object v0, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v3, Lio/rong/imlib/cs/CustomServiceManager$13;

    invoke-direct {v3, v1, v2}, Lio/rong/imlib/cs/CustomServiceManager$13;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_22
    :goto_f
    return v9

    .line 438
    :cond_23
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/CSPullEvaluateMessage;

    if-eqz v0, :cond_25

    .line 439
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    check-cast v0, Lio/rong/message/CSPullEvaluateMessage;

    .line 440
    iget-object v2, v1, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getTargetId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    if-eqz v2, :cond_24

    .line 441
    iget-wide v3, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v5, v3, v6

    if-eqz v5, :cond_24

    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getSentTime()J

    move-result-wide v3

    iget-wide v5, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->time:J

    cmp-long v7, v3, v5

    if-lez v7, :cond_24

    .line 442
    invoke-virtual {v0}, Lio/rong/message/CSPullEvaluateMessage;->getMsgId()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->sid:Ljava/lang/String;

    .line 443
    iget-object v3, v1, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v4, Lio/rong/imlib/cs/CustomServiceManager$16;

    invoke-direct {v4, v1, v2, v0}, Lio/rong/imlib/cs/CustomServiceManager$16;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;Lio/rong/message/CSPullEvaluateMessage;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_24
    return v9

    .line 452
    :cond_25
    invoke-virtual/range {p1 .. p1}, Lio/rong/imlib/model/Message;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object v0

    instance-of v0, v0, Lio/rong/message/CSPullLeaveMessage;

    if-eqz v0, :cond_26

    return v8

    :cond_26
    return v3

    :pswitch_data_0
    .packed-switch 0x31
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public sendChangeModelMessage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 542
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    .line 543
    iget-object v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->sid:Ljava/lang/String;

    iget-object v2, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->uid:Ljava/lang/String;

    iget-object v0, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->pid:Ljava/lang/String;

    invoke-static {v1, v2, v0, p2}, Lio/rong/message/CSChangeModeMessage;->obtain(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/rong/message/CSChangeModeMessage;

    move-result-object v6

    .line 544
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v3

    sget-object v4, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    new-instance v9, Lio/rong/imlib/cs/CustomServiceManager$18;

    invoke-direct {v9, p0, p1}, Lio/rong/imlib/cs/CustomServiceManager$18;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Ljava/lang/String;)V

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v5, p1

    invoke-virtual/range {v3 .. v9}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method public setHumanEvaluateListener(Lio/rong/imlib/cs/CustomServiceManager$OnHumanEvaluateListener;)V
    .locals 0

    .line 868
    iput-object p1, p0, Lio/rong/imlib/cs/CustomServiceManager;->onHumanEvaluateListener:Lio/rong/imlib/cs/CustomServiceManager$OnHumanEvaluateListener;

    return-void
.end method

.method public startCustomService(Ljava/lang/String;Lio/rong/imlib/ICustomServiceListener;Lio/rong/imlib/model/CSCustomServiceInfo;)V
    .locals 3

    const-string v0, ""

    .line 479
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 480
    sget-object p1, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    const-string p2, "startCustomService kefuId should not be null!"

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 485
    :cond_0
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 486
    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    if-eqz v1, :cond_1

    .line 488
    iput-object v2, v1, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    .line 489
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-nez p3, :cond_2

    .line 493
    new-instance p3, Lio/rong/imlib/model/CSCustomServiceInfo$Builder;

    invoke-direct {p3}, Lio/rong/imlib/model/CSCustomServiceInfo$Builder;-><init>()V

    .line 494
    invoke-virtual {p3}, Lio/rong/imlib/model/CSCustomServiceInfo$Builder;->build()Lio/rong/imlib/model/CSCustomServiceInfo;

    move-result-object p3

    .line 496
    :cond_2
    new-instance v1, Lio/rong/message/CSHandShakeMessage;

    invoke-direct {v1}, Lio/rong/message/CSHandShakeMessage;-><init>()V

    .line 497
    invoke-virtual {v1, p3}, Lio/rong/message/CSHandShakeMessage;->setCustomInfo(Lio/rong/imlib/model/CSCustomServiceInfo;)V

    .line 498
    new-instance p3, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    invoke-direct {p3, v2}, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;-><init>(Lio/rong/imlib/cs/CustomServiceManager$1;)V

    .line 499
    iput-object p2, p3, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    .line 500
    iget-object v2, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    if-eqz v2, :cond_3

    .line 501
    invoke-virtual {v2, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 505
    :cond_3
    :try_start_0
    sget-object p3, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-static {p1, p3, v1}, Lio/rong/imlib/model/Message;->obtain(Ljava/lang/String;Lio/rong/imlib/model/Conversation$ConversationType;Lio/rong/imlib/model/MessageContent;)Lio/rong/imlib/model/Message;

    move-result-object p3

    .line 506
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->libStub:Lio/rong/imlib/IHandler;

    if-eqz v1, :cond_4

    .line 507
    iget-object v1, p0, Lio/rong/imlib/cs/CustomServiceManager;->libStub:Lio/rong/imlib/IHandler;

    new-instance v2, Lio/rong/imlib/cs/CustomServiceManager$17;

    invoke-direct {v2, p0, p1, p2}, Lio/rong/imlib/cs/CustomServiceManager$17;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Ljava/lang/String;Lio/rong/imlib/ICustomServiceListener;)V

    invoke-interface {v1, p3, v0, v0, v2}, Lio/rong/imlib/IHandler;->sendMessage(Lio/rong/imlib/model/Message;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/ISendMessageCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 530
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_0
    return-void
.end method

.method public stopCustomService(Ljava/lang/String;)V
    .locals 11

    .line 815
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 816
    sget-object p1, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    const-string v0, "stopCustomService kefuId should not be null!"

    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 819
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 820
    sget-object v0, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stopCustomService "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not started yet!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 823
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    .line 824
    iget-object v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->sid:Ljava/lang/String;

    iget-object v2, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->uid:Ljava/lang/String;

    iget-object v3, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->pid:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lio/rong/message/CSSuspendMessage;->obtain(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lio/rong/message/CSSuspendMessage;

    move-result-object v7

    .line 825
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v4

    sget-object v5, Lio/rong/imlib/model/Conversation$ConversationType;->CUSTOMER_SERVICE:Lio/rong/imlib/model/Conversation$ConversationType;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lio/rong/imlib/cs/CustomServiceManager$24;

    invoke-direct {v10, p0}, Lio/rong/imlib/cs/CustomServiceManager$24;-><init>(Lio/rong/imlib/cs/CustomServiceManager;)V

    move-object v6, p1

    invoke-virtual/range {v4 .. v10}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    const/4 v1, 0x0

    .line 841
    iput-object v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->customServiceListener:Lio/rong/imlib/ICustomServiceListener;

    .line 842
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public switchToHumanMode(Ljava/lang/String;)V
    .locals 3

    .line 579
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 580
    sget-object p1, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    const-string v0, "switchToHumanMode kefuId should not be null!"

    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 583
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 584
    sget-object v0, Lio/rong/imlib/cs/CustomServiceManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "switchToHumanMode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not started yet!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 587
    :cond_1
    iget-object v0, p0, Lio/rong/imlib/cs/CustomServiceManager;->customServiceCache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;

    .line 588
    iget-object v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->groupList:Ljava/util/ArrayList;

    if-eqz v1, :cond_2

    iget-object v1, v0, Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;->groupList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 589
    iget-object p1, p0, Lio/rong/imlib/cs/CustomServiceManager;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lio/rong/imlib/cs/CustomServiceManager$19;

    invoke-direct {v1, p0, v0}, Lio/rong/imlib/cs/CustomServiceManager$19;-><init>(Lio/rong/imlib/cs/CustomServiceManager;Lio/rong/imlib/cs/CustomServiceManager$CustomServiceProfile;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 598
    invoke-virtual {p0, p1, v0}, Lio/rong/imlib/cs/CustomServiceManager;->sendChangeModelMessage(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
