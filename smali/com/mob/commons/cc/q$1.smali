.class Lcom/mob/commons/cc/q$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/cc/q;->a(Ljava/lang/Object;Z[Ljava/lang/Class;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Object;

.field final synthetic b:Z

.field final synthetic c:Lcom/mob/commons/cc/q;


# direct methods
.method constructor <init>(Lcom/mob/commons/cc/q;Ljava/lang/Object;Z)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/mob/commons/cc/q$1;->c:Lcom/mob/commons/cc/q;

    iput-object p2, p0, Lcom/mob/commons/cc/q$1;->a:Ljava/lang/Object;

    iput-boolean p3, p0, Lcom/mob/commons/cc/q$1;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 p1, 0x0

    .line 122
    :try_start_0
    iget-object v0, p0, Lcom/mob/commons/cc/q$1;->a:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 123
    iget-object v0, p0, Lcom/mob/commons/cc/q$1;->a:Ljava/lang/Object;

    instance-of v0, v0, Lcom/mob/commons/cc/x;

    if-eqz v0, :cond_0

    .line 124
    iget-object p2, p0, Lcom/mob/commons/cc/q$1;->a:Ljava/lang/Object;

    check-cast p2, Lcom/mob/commons/cc/x;

    goto :goto_0

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/mob/commons/cc/q$1;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mob/commons/cc/x;

    goto :goto_0

    :cond_1
    move-object p2, p1

    :goto_0
    if-eqz p2, :cond_5

    const/4 v0, 0x0

    if-nez p3, :cond_2

    new-array p3, v0, [Ljava/lang/Object;

    .line 134
    :cond_2
    iget-boolean v1, p0, Lcom/mob/commons/cc/q$1;->b:Z

    if-eqz v1, :cond_3

    .line 135
    invoke-virtual {p2, p3}, Lcom/mob/commons/cc/x;->b([Ljava/lang/Object;)Ljava/util/LinkedList;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    goto :goto_1

    .line 138
    :cond_3
    :try_start_1
    invoke-virtual {p2, p3}, Lcom/mob/commons/cc/x;->b([Ljava/lang/Object;)Ljava/util/LinkedList;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 144
    :goto_1
    :try_start_2
    invoke-virtual {p2}, Ljava/util/LinkedList;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {p2, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :goto_2
    return-object p1

    :catchall_0
    move-exception p2

    .line 141
    :try_start_3
    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    nop

    goto :goto_3

    :catchall_2
    :cond_5
    move-object p2, p1

    :goto_3
    if-nez p2, :cond_6

    return-object p1

    .line 148
    :cond_6
    throw p2
.end method
