.class public Lcom/umeng/union/internal/o0$b$c;
.super Ljava/lang/Object;
.source "UMAdSplash.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0$b;->show(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:J

.field public final synthetic b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Landroid/view/ViewGroup;

.field public final synthetic f:Lcom/umeng/union/widget/UMNativeLayout;

.field public final synthetic g:Lcom/umeng/union/internal/o0$b;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0$b;JLcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Ljava/lang/String;Landroid/widget/TextView;Landroid/view/ViewGroup;Lcom/umeng/union/widget/UMNativeLayout;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b$c;->g:Lcom/umeng/union/internal/o0$b;

    iput-wide p2, p0, Lcom/umeng/union/internal/o0$b$c;->a:J

    iput-object p4, p0, Lcom/umeng/union/internal/o0$b$c;->b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    iput-object p5, p0, Lcom/umeng/union/internal/o0$b$c;->c:Ljava/lang/String;

    iput-object p6, p0, Lcom/umeng/union/internal/o0$b$c;->d:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/umeng/union/internal/o0$b$c;->e:Landroid/view/ViewGroup;

    iput-object p8, p0, Lcom/umeng/union/internal/o0$b$c;->f:Lcom/umeng/union/widget/UMNativeLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1
    :try_start_0
    iget-wide v0, p0, Lcom/umeng/union/internal/o0$b$c;->a:J

    iget-object v2, p0, Lcom/umeng/union/internal/o0$b$c;->b:Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    invoke-virtual {v2}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-float v2, v0

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v2, v3

    float-to-double v2, v2

    .line 2
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    .line 3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/umeng/union/internal/o0$b$c;->c:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "s"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-wide/16 v3, 0x64

    cmp-long v5, v0, v3

    if-lez v5, :cond_0

    .line 5
    iget-object v3, p0, Lcom/umeng/union/internal/o0$b$c;->d:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v2

    const-wide/16 v3, 0x3e8

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 9
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$c;->g:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "exposed_countdown"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 12
    :catch_0
    :try_start_2
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$c;->g:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 13
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$c;->d:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$c;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 14
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$c;->e:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$c;->f:Lcom/umeng/union/widget/UMNativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 17
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method
