.class Lcom/taobao/aranger/utils/CallbackManager$CallbackWrapper;
.super Ljava/lang/Object;
.source "CallbackManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/aranger/utils/CallbackManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CallbackWrapper"
.end annotation


# instance fields
.field private final mCallback:Ljava/lang/Object;

.field private final mUiThread:Z


# direct methods
.method constructor <init>(ZLjava/lang/Object;Z)V
    .locals 0

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 133
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/taobao/aranger/utils/CallbackManager$CallbackWrapper;->mCallback:Ljava/lang/Object;

    goto :goto_0

    .line 135
    :cond_0
    iput-object p2, p0, Lcom/taobao/aranger/utils/CallbackManager$CallbackWrapper;->mCallback:Ljava/lang/Object;

    .line 137
    :goto_0
    iput-boolean p3, p0, Lcom/taobao/aranger/utils/CallbackManager$CallbackWrapper;->mUiThread:Z

    return-void
.end method


# virtual methods
.method get()Landroid/support/v4/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/support/v4/util/Pair<",
            "Ljava/lang/Boolean;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lcom/taobao/aranger/utils/CallbackManager$CallbackWrapper;->mCallback:Ljava/lang/Object;

    instance-of v1, v0, Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_0

    .line 144
    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    .line 148
    :cond_0
    new-instance v1, Landroid/support/v4/util/Pair;

    iget-boolean v2, p0, Lcom/taobao/aranger/utils/CallbackManager$CallbackWrapper;->mUiThread:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Landroid/support/v4/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method
