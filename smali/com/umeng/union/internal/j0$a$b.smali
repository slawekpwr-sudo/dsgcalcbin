.class public Lcom/umeng/union/internal/j0$a$b;
.super Ljava/lang/Object;
.source "UMAdNative.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/j0$a;->bindView(Landroid/content/Context;Lcom/umeng/union/widget/UMNativeLayout;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

.field public final synthetic b:Lcom/umeng/union/internal/j0$a;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/j0$a;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/j0$a$b;->b:Lcom/umeng/union/internal/j0$a;

    iput-object p2, p0, Lcom/umeng/union/internal/j0$a$b;->a:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const/4 v0, 0x1

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/umeng/union/internal/j0$a$b;->b:Lcom/umeng/union/internal/j0$a;

    iget-object v1, v1, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "clicked"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 2
    iget-object v1, p0, Lcom/umeng/union/internal/j0$a$b;->b:Lcom/umeng/union/internal/j0$a;

    iget-object v1, v1, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "exposed_duration"

    :try_start_1
    iget-object v3, p0, Lcom/umeng/union/internal/j0$a$b;->a:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    invoke-virtual {v3}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 3
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/union/internal/j0$a$b;->b:Lcom/umeng/union/internal/j0$a;

    iget-object v2, v2, Lcom/umeng/union/internal/j0$a;->b:Lcom/umeng/union/internal/p;

    new-instance v3, Lcom/umeng/union/internal/j0$a$b$a;

    invoke-direct {v3, p0, p1}, Lcom/umeng/union/internal/j0$a$b$a;-><init>(Lcom/umeng/union/internal/j0$a$b;Landroid/view/View;)V

    invoke-static {v1, v2, v3}, Lcom/umeng/union/internal/w0;->a(Landroid/content/Context;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "click error:"

    aput-object v3, v1, v2

    .line 23
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    const-string p1, "Native"

    invoke-static {p1, v1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
