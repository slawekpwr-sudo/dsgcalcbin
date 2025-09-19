.class Lcom/yanhua/femv2/common/AppContext$MyRYReceiveListener;
.super Ljava/lang/Object;
.source "AppContext.java"

# interfaces
.implements Lio/rong/imkit/RongIM$OnReceiveUnreadCountChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/common/AppContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyRYReceiveListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/common/AppContext;


# direct methods
.method private constructor <init>(Lcom/yanhua/femv2/common/AppContext;)V
    .locals 0

    .line 670
    iput-object p1, p0, Lcom/yanhua/femv2/common/AppContext$MyRYReceiveListener;->this$0:Lcom/yanhua/femv2/common/AppContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/yanhua/femv2/common/AppContext;Lcom/yanhua/femv2/common/AppContext$1;)V
    .locals 0

    .line 670
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/common/AppContext$MyRYReceiveListener;-><init>(Lcom/yanhua/femv2/common/AppContext;)V

    return-void
.end method


# virtual methods
.method public onMessageIncreased(I)V
    .locals 0

    return-void
.end method
