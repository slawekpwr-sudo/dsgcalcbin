.class public Lcom/umeng/union/internal/o0$b$d$a$b;
.super Ljava/lang/Object;
.source "UMAdSplash.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0$b$d$a;->a(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/o0$b$d$a;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0$b$d$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b$d$a$b;->a:Lcom/umeng/union/internal/o0$b$d$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$d$a$b;->a:Lcom/umeng/union/internal/o0$b$d$a;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b$d$a;->b:Lcom/umeng/union/internal/o0$b$d;

    iget-object v1, v0, Lcom/umeng/union/internal/o0$b$d;->b:Landroid/view/ViewGroup;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b$d;->c:Lcom/umeng/union/widget/UMNativeLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method
