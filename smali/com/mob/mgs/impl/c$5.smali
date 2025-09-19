.class final Lcom/mob/mgs/impl/c$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/mgs/impl/c;->a(Landroid/content/Context;Ljava/lang/String;Lcom/mob/tools/utils/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/utils/b;


# direct methods
.method constructor <init>(Lcom/mob/tools/utils/b;)V
    .locals 0

    .line 766
    iput-object p1, p0, Lcom/mob/mgs/impl/c$5;->a:Lcom/mob/tools/utils/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [I

    .line 770
    invoke-virtual {p1, v1}, Lcom/mob/tools/utils/DH$DHResponse;->getPInfoForce([I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 772
    iget-object v1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-nez v1, :cond_0

    iget-object v1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v1, v1, 0x80

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/high16 v3, 0x200000

    .line 774
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr p1, v3

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz v1, :cond_2

    if-eqz p1, :cond_2

    .line 776
    iget-object p1, p0, Lcom/mob/mgs/impl/c$5;->a:Lcom/mob/tools/utils/b;

    if-eqz p1, :cond_4

    .line 777
    iget-object p1, p0, Lcom/mob/mgs/impl/c$5;->a:Lcom/mob/tools/utils/b;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    goto :goto_2

    .line 780
    :cond_2
    iget-object p1, p0, Lcom/mob/mgs/impl/c$5;->a:Lcom/mob/tools/utils/b;

    if-eqz p1, :cond_4

    .line 781
    iget-object p1, p0, Lcom/mob/mgs/impl/c$5;->a:Lcom/mob/tools/utils/b;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    goto :goto_2

    .line 785
    :cond_3
    iget-object p1, p0, Lcom/mob/mgs/impl/c$5;->a:Lcom/mob/tools/utils/b;

    if-eqz p1, :cond_4

    .line 786
    iget-object p1, p0, Lcom/mob/mgs/impl/c$5;->a:Lcom/mob/tools/utils/b;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 790
    invoke-static {}, Lcom/mob/mgs/impl/e;->a()Lcom/mob/mgs/impl/e;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mob/mgs/impl/e;->b(Ljava/lang/Throwable;)V

    .line 791
    iget-object p1, p0, Lcom/mob/mgs/impl/c$5;->a:Lcom/mob/tools/utils/b;

    if-eqz p1, :cond_4

    .line 792
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    :cond_4
    :goto_2
    return-void
.end method
