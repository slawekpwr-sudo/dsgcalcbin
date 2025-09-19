.class public Lcom/umeng/union/internal/h0$d;
.super Ljava/lang/Object;
.source "UMAdInterstitial.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/h0;->a(Landroid/app/Activity;Lcom/umeng/union/internal/p;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/u;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/p;

.field public final synthetic b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

.field public final synthetic c:Lcom/umeng/union/internal/u;

.field public final synthetic d:Lcom/umeng/union/internal/h0;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/h0;Lcom/umeng/union/internal/p;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Lcom/umeng/union/internal/u;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/h0$d;->d:Lcom/umeng/union/internal/h0;

    iput-object p2, p0, Lcom/umeng/union/internal/h0$d;->a:Lcom/umeng/union/internal/p;

    iput-object p3, p0, Lcom/umeng/union/internal/h0$d;->b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    iput-object p4, p0, Lcom/umeng/union/internal/h0$d;->c:Lcom/umeng/union/internal/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/h0$d;->a:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "clicked"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/h0$d;->a:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "exposed_duration"

    :try_start_1
    iget-object v2, p0, Lcom/umeng/union/internal/h0$d;->b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    invoke-virtual {v2}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 3
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/h0$d;->a:Lcom/umeng/union/internal/p;

    new-instance v2, Lcom/umeng/union/internal/h0$d$a;

    invoke-direct {v2, p0, p1}, Lcom/umeng/union/internal/h0$d$a;-><init>(Lcom/umeng/union/internal/h0$d;Landroid/view/View;)V

    invoke-static {v0, v1, v2}, Lcom/umeng/union/internal/w0;->a(Landroid/content/Context;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V

    .line 21
    iget-object p1, p0, Lcom/umeng/union/internal/h0$d;->d:Lcom/umeng/union/internal/h0;

    invoke-static {p1}, Lcom/umeng/union/internal/h0;->b(Lcom/umeng/union/internal/h0;)Lcom/umeng/union/internal/i0;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 22
    invoke-virtual {p1}, Lcom/umeng/union/internal/i0;->dismiss()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
