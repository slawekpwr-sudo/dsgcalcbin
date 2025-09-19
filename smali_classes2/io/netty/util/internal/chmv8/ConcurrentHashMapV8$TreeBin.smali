.class final Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;
.super Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;
.source "ConcurrentHashMapV8.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TreeBin"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final LOCKSTATE:J

.field static final READER:I = 0x4

.field private static final U:Lsun/misc/Unsafe;

.field static final WAITER:I = 0x2

.field static final WRITER:I = 0x1


# instance fields
.field volatile first:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field volatile lockState:I

.field root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field volatile waiter:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 2595
    const-class v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;

    .line 3103
    :try_start_0
    invoke-static {}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;->access$000()Lsun/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->U:Lsun/misc/Unsafe;

    .line 3104
    const-class v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;

    .line 3105
    sget-object v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->U:Lsun/misc/Unsafe;

    const-string v2, "lockState"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v1, v0}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v0

    sput-wide v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->LOCKSTATE:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 3108
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method constructor <init>(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x2

    .line 2609
    invoke-direct {p0, v1, v0, v0, v0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;)V

    .line 2610
    iput-object p1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->first:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-object v1, v0

    :goto_0
    if-eqz p1, :cond_8

    .line 2613
    iget-object v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->next:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;

    check-cast v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2614
    iput-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iput-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    const/4 v3, 0x0

    if-nez v1, :cond_0

    .line 2616
    iput-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2617
    iput-boolean v3, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    :goto_1
    move-object v1, p1

    goto :goto_7

    .line 2621
    :cond_0
    iget-object v4, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->key:Ljava/lang/Object;

    .line 2622
    iget v5, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->hash:I

    move-object v7, v0

    move-object v6, v1

    .line 2626
    :goto_2
    iget v8, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->hash:I

    if-le v8, v5, :cond_1

    const/4 v8, -0x1

    goto :goto_4

    :cond_1
    if-ge v8, v5, :cond_2

    const/4 v8, 0x1

    goto :goto_4

    :cond_2
    if-nez v7, :cond_4

    .line 2630
    invoke-static {v4}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;->comparableClassFor(Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v7

    if-eqz v7, :cond_3

    goto :goto_3

    :cond_3
    const/4 v8, 0x0

    goto :goto_4

    .line 2632
    :cond_4
    :goto_3
    iget-object v8, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->key:Ljava/lang/Object;

    invoke-static {v7, v4, v8}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;->compareComparables(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v8

    :goto_4
    if-gtz v8, :cond_5

    .line 2636
    iget-object v9, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_5

    :cond_5
    iget-object v9, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :goto_5
    if-nez v9, :cond_7

    .line 2637
    iput-object v6, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-gtz v8, :cond_6

    .line 2639
    iput-object p1, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_6

    .line 2641
    :cond_6
    iput-object p1, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2642
    :goto_6
    invoke-static {v1, p1}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->balanceInsertion(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p1

    goto :goto_1

    :goto_7
    move-object p1, v2

    goto :goto_0

    :cond_7
    move-object v6, v9

    goto :goto_2

    .line 2648
    :cond_8
    iput-object v1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    return-void
.end method

.method static balanceDeletion(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;)",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;"
        }
    .end annotation

    :goto_0
    if-eqz p1, :cond_1d

    if-ne p1, p0, :cond_0

    goto/16 :goto_b

    .line 2987
    :cond_0
    iget-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 2988
    iput-boolean v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    return-object p1

    .line 2991
    :cond_1
    iget-boolean v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz v2, :cond_2

    .line 2992
    iput-boolean v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    return-object p0

    .line 2995
    :cond_2
    iget-object v2, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, p1, :cond_10

    .line 2996
    iget-object v2, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v2, :cond_4

    iget-boolean v5, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz v5, :cond_4

    .line 2997
    iput-boolean v1, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2998
    iput-boolean v4, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2999
    invoke-static {p0, v0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateLeft(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    .line 3000
    iget-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v0, :cond_3

    move-object v2, v3

    goto :goto_1

    :cond_3
    iget-object v2, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :cond_4
    :goto_1
    if-nez v2, :cond_5

    goto/16 :goto_7

    .line 3005
    :cond_5
    iget-object v5, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iget-object v6, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v6, :cond_6

    .line 3006
    iget-boolean v7, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-nez v7, :cond_7

    :cond_6
    if-eqz v5, :cond_f

    iget-boolean v7, v5, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-nez v7, :cond_7

    goto :goto_5

    :cond_7
    if-eqz v6, :cond_8

    .line 3012
    iget-boolean v6, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-nez v6, :cond_b

    :cond_8
    if-eqz v5, :cond_9

    .line 3014
    iput-boolean v1, v5, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3015
    :cond_9
    iput-boolean v4, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3016
    invoke-static {p0, v2}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateRight(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    .line 3017
    iget-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v0, :cond_a

    goto :goto_2

    :cond_a
    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :goto_2
    move-object v2, v3

    :cond_b
    if-eqz v2, :cond_d

    if-nez v0, :cond_c

    const/4 p1, 0x0

    goto :goto_3

    .line 3021
    :cond_c
    iget-boolean p1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    :goto_3
    iput-boolean p1, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3022
    iget-object p1, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz p1, :cond_d

    .line 3023
    iput-boolean v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    :cond_d
    if-eqz v0, :cond_e

    .line 3026
    iput-boolean v1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3027
    invoke-static {p0, v0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateLeft(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    :cond_e
    :goto_4
    move-object p1, p0

    goto :goto_0

    .line 3008
    :cond_f
    :goto_5
    iput-boolean v4, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    goto :goto_7

    :cond_10
    if-eqz v2, :cond_12

    .line 3034
    iget-boolean v5, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz v5, :cond_12

    .line 3035
    iput-boolean v1, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3036
    iput-boolean v4, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3037
    invoke-static {p0, v0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateRight(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    .line 3038
    iget-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v0, :cond_11

    move-object v2, v3

    goto :goto_6

    :cond_11
    iget-object v2, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :cond_12
    :goto_6
    if-nez v2, :cond_13

    :goto_7
    move-object p1, v0

    goto/16 :goto_0

    .line 3043
    :cond_13
    iget-object v5, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iget-object v6, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v5, :cond_14

    .line 3044
    iget-boolean v7, v5, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-nez v7, :cond_15

    :cond_14
    if-eqz v6, :cond_1c

    iget-boolean v7, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-nez v7, :cond_15

    goto :goto_a

    :cond_15
    if-eqz v5, :cond_16

    .line 3050
    iget-boolean v5, v5, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-nez v5, :cond_19

    :cond_16
    if-eqz v6, :cond_17

    .line 3052
    iput-boolean v1, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3053
    :cond_17
    iput-boolean v4, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3054
    invoke-static {p0, v2}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateLeft(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    .line 3055
    iget-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v0, :cond_18

    goto :goto_8

    :cond_18
    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :goto_8
    move-object v2, v3

    :cond_19
    if-eqz v2, :cond_1b

    if-nez v0, :cond_1a

    const/4 p1, 0x0

    goto :goto_9

    .line 3059
    :cond_1a
    iget-boolean p1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    :goto_9
    iput-boolean p1, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3060
    iget-object p1, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz p1, :cond_1b

    .line 3061
    iput-boolean v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    :cond_1b
    if-eqz v0, :cond_e

    .line 3064
    iput-boolean v1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 3065
    invoke-static {p0, v0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateRight(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    goto :goto_4

    .line 3046
    :cond_1c
    :goto_a
    iput-boolean v4, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    goto :goto_7

    :cond_1d
    :goto_b
    return-object p0
.end method

.method static balanceInsertion(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;)",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;"
        }
    .end annotation

    const/4 v0, 0x1

    .line 2929
    iput-boolean v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2931
    :goto_0
    iget-object v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 2932
    iput-boolean v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    return-object p1

    .line 2935
    :cond_0
    iget-boolean v3, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz v3, :cond_a

    iget-object v3, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v3, :cond_1

    goto/16 :goto_5

    .line 2937
    :cond_1
    iget-object v4, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    const/4 v5, 0x0

    if-ne v1, v4, :cond_5

    .line 2938
    iget-object v4, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v4, :cond_2

    iget-boolean v6, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz v6, :cond_2

    .line 2939
    iput-boolean v2, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2940
    iput-boolean v2, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2941
    iput-boolean v0, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    goto :goto_2

    .line 2945
    :cond_2
    iget-object v4, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne p1, v4, :cond_4

    .line 2946
    invoke-static {p0, v1}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateLeft(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    .line 2947
    iget-object p1, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez p1, :cond_3

    move-object v3, v5

    goto :goto_1

    :cond_3
    iget-object v3, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_1

    :cond_4
    move-object v7, v1

    move-object v1, p1

    move-object p1, v7

    :goto_1
    if-eqz p1, :cond_9

    .line 2950
    iput-boolean v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz v3, :cond_9

    .line 2952
    iput-boolean v0, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2953
    invoke-static {p0, v3}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateRight(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    goto :goto_4

    :cond_5
    if-eqz v4, :cond_6

    .line 2959
    iget-boolean v6, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz v6, :cond_6

    .line 2960
    iput-boolean v2, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2961
    iput-boolean v2, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2962
    iput-boolean v0, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    :goto_2
    move-object p1, v3

    goto :goto_0

    .line 2966
    :cond_6
    iget-object v4, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne p1, v4, :cond_8

    .line 2967
    invoke-static {p0, v1}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateRight(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    .line 2968
    iget-object p1, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez p1, :cond_7

    move-object v3, v5

    goto :goto_3

    :cond_7
    iget-object v3, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_3

    :cond_8
    move-object v7, v1

    move-object v1, p1

    move-object p1, v7

    :goto_3
    if-eqz p1, :cond_9

    .line 2971
    iput-boolean v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz v3, :cond_9

    .line 2973
    iput-boolean v0, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2974
    invoke-static {p0, v3}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->rotateLeft(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p0

    :cond_9
    :goto_4
    move-object p1, v1

    goto :goto_0

    :cond_a
    :goto_5
    return-object p0
.end method

.method static checkInvariants(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;)Z"
        }
    .end annotation

    .line 3078
    iget-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iget-object v1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iget-object v2, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 3079
    iget-object v3, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->prev:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iget-object v4, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->next:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;

    check-cast v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    const/4 v5, 0x0

    if-eqz v3, :cond_0

    .line 3080
    iget-object v3, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->next:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;

    if-eq v3, p0, :cond_0

    return v5

    :cond_0
    if-eqz v4, :cond_1

    .line 3082
    iget-object v3, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->prev:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eq v3, p0, :cond_1

    return v5

    :cond_1
    if-eqz v0, :cond_2

    .line 3084
    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eq p0, v3, :cond_2

    iget-object v0, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eq p0, v0, :cond_2

    return v5

    :cond_2
    if-eqz v1, :cond_4

    .line 3086
    iget-object v0, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne v0, p0, :cond_3

    iget v0, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->hash:I

    iget v3, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->hash:I

    if-le v0, v3, :cond_4

    :cond_3
    return v5

    :cond_4
    if-eqz v2, :cond_6

    .line 3088
    iget-object v0, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne v0, p0, :cond_5

    iget v0, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->hash:I

    iget v3, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->hash:I

    if-ge v0, v3, :cond_6

    :cond_5
    return v5

    .line 3090
    :cond_6
    iget-boolean p0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz p0, :cond_7

    if-eqz v1, :cond_7

    iget-boolean p0, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz p0, :cond_7

    if-eqz v2, :cond_7

    iget-boolean p0, v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz p0, :cond_7

    return v5

    :cond_7
    if-eqz v1, :cond_8

    .line 3092
    invoke-static {v1}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->checkInvariants(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Z

    move-result p0

    if-nez p0, :cond_8

    return v5

    :cond_8
    if-eqz v2, :cond_9

    .line 3094
    invoke-static {v2}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->checkInvariants(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Z

    move-result p0

    if-nez p0, :cond_9

    return v5

    :cond_9
    const/4 p0, 0x1

    return p0
.end method

.method private final contendedLock()V
    .locals 7

    const/4 v0, 0x0

    .line 2672
    :cond_0
    :goto_0
    iget v5, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->lockState:I

    and-int/lit8 v1, v5, 0x1

    if-nez v1, :cond_2

    .line 2673
    sget-object v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->U:Lsun/misc/Unsafe;

    sget-wide v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->LOCKSTATE:J

    const/4 v6, 0x1

    move-object v2, p0

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result v1

    if-eqz v1, :cond_0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 2675
    iput-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->waiter:Ljava/lang/Thread;

    :cond_1
    return-void

    :cond_2
    and-int/lit8 v1, v5, 0x2

    if-nez v1, :cond_3

    .line 2680
    sget-object v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->U:Lsun/misc/Unsafe;

    sget-wide v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->LOCKSTATE:J

    or-int/lit8 v6, v5, 0x2

    move-object v2, p0

    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2682
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->waiter:Ljava/lang/Thread;

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_0

    .line 2686
    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->park(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method private final lockRoot()V
    .locals 6

    .line 2655
    sget-object v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->U:Lsun/misc/Unsafe;

    sget-wide v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->LOCKSTATE:J

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2656
    invoke-direct {p0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->contendedLock()V

    :cond_0
    return-void
.end method

.method static rotateLeft(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;)",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 2894
    iget-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v0, :cond_3

    .line 2895
    iget-object v1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iput-object v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v1, :cond_0

    .line 2896
    iput-object p1, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2897
    :cond_0
    iget-object v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iput-object v1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v1, :cond_1

    const/4 p0, 0x0

    .line 2898
    iput-boolean p0, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    move-object p0, v0

    goto :goto_0

    .line 2899
    :cond_1
    iget-object v2, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne v2, p1, :cond_2

    .line 2900
    iput-object v0, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_0

    .line 2902
    :cond_2
    iput-object v0, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2903
    :goto_0
    iput-object p1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2904
    iput-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :cond_3
    return-object p0
.end method

.method static rotateRight(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;)",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 2912
    iget-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v0, :cond_3

    .line 2913
    iget-object v1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iput-object v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v1, :cond_0

    .line 2914
    iput-object p1, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2915
    :cond_0
    iget-object v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iput-object v1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v1, :cond_1

    const/4 p0, 0x0

    .line 2916
    iput-boolean p0, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    move-object p0, v0

    goto :goto_0

    .line 2917
    :cond_1
    iget-object v2, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne v2, p1, :cond_2

    .line 2918
    iput-object v0, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_0

    .line 2920
    :cond_2
    iput-object v0, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2921
    :goto_0
    iput-object p1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2922
    iput-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :cond_3
    return-object p0
.end method

.method private final unlockRoot()V
    .locals 1

    const/4 v0, 0x0

    .line 2663
    iput v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->lockState:I

    return-void
.end method


# virtual methods
.method final find(ILjava/lang/Object;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Object;",
            ")",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node<",
            "TK;TV;>;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_8

    .line 2697
    iget-object v1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->first:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :goto_0
    if-eqz v1, :cond_8

    .line 2699
    iget v6, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->lockState:I

    and-int/lit8 v2, v6, 0x3

    if-eqz v2, :cond_1

    .line 2700
    iget v2, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;->hash:I

    if-ne v2, p1, :cond_7

    iget-object v2, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;->key:Ljava/lang/Object;

    if-eq v2, p2, :cond_0

    if-eqz v2, :cond_7

    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    :cond_0
    return-object v1

    .line 2704
    :cond_1
    sget-object v2, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->U:Lsun/misc/Unsafe;

    sget-wide v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->LOCKSTATE:J

    add-int/lit8 v7, v6, 0x4

    move-object v3, p0

    invoke-virtual/range {v2 .. v7}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result v2

    if-eqz v2, :cond_7

    const/4 v2, 0x6

    .line 2708
    :try_start_0
    iget-object v1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1, p1, p2, v0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->findTreeNode(ILjava/lang/Object;Ljava/lang/Class;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2713
    :cond_3
    :goto_1
    sget-object v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->U:Lsun/misc/Unsafe;

    sget-wide v5, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->LOCKSTATE:J

    iget p1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->lockState:I

    add-int/lit8 v8, p1, -0x4

    move-object v4, p0

    move v7, p1

    invoke-virtual/range {v3 .. v8}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result p2

    if-eqz p2, :cond_3

    if-ne p1, v2, :cond_4

    .line 2716
    iget-object p1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->waiter:Ljava/lang/Thread;

    if-eqz p1, :cond_4

    .line 2717
    invoke-static {p1}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_4
    return-object v0

    :catchall_0
    move-exception p1

    move-object v3, p1

    .line 2713
    :cond_5
    sget-object v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->U:Lsun/misc/Unsafe;

    sget-wide v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->LOCKSTATE:J

    iget p1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->lockState:I

    add-int/lit8 v9, p1, -0x4

    move-object v5, p0

    move v8, p1

    invoke-virtual/range {v4 .. v9}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    move-result p2

    if-eqz p2, :cond_5

    if-ne p1, v2, :cond_6

    .line 2716
    iget-object p1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->waiter:Ljava/lang/Thread;

    if-eqz p1, :cond_6

    .line 2717
    invoke-static {p1}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    .line 2718
    :cond_6
    throw v3

    .line 2697
    :cond_7
    iget-object v1, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;->next:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;

    goto :goto_0

    :cond_8
    return-object v0
.end method

.method final putTreeVal(ILjava/lang/Object;Ljava/lang/Object;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITK;TV;)",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;"
        }
    .end annotation

    .line 2732
    iget-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    const/4 v1, 0x0

    move-object v2, v1

    :goto_0
    if-nez v0, :cond_0

    .line 2735
    new-instance v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, v0

    move v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v3 .. v8}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)V

    iput-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iput-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->first:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto/16 :goto_6

    .line 2738
    :cond_0
    iget v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->hash:I

    const/4 v4, -0x1

    const/4 v8, 0x1

    if-le v3, p1, :cond_2

    :cond_1
    :goto_1
    const/4 v9, -0x1

    goto :goto_3

    :cond_2
    if-ge v3, p1, :cond_3

    :goto_2
    const/4 v9, 0x1

    goto :goto_3

    .line 2742
    :cond_3
    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->key:Ljava/lang/Object;

    if-eq v3, p2, :cond_f

    if-eqz v3, :cond_4

    invoke-virtual {p2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto/16 :goto_7

    :cond_4
    if-nez v2, :cond_5

    .line 2744
    invoke-static {p2}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;->comparableClassFor(Ljava/lang/Object;)Ljava/lang/Class;

    move-result-object v2

    if-eqz v2, :cond_6

    :cond_5
    invoke-static {v2, p2, v3}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8;->compareComparables(Ljava/lang/Class;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    if-nez v3, :cond_9

    .line 2747
    :cond_6
    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v3, :cond_7

    goto :goto_2

    .line 2749
    :cond_7
    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v3, :cond_1

    invoke-virtual {v3, p1, p2, v2}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->findTreeNode(ILjava/lang/Object;Ljava/lang/Class;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object v3

    if-nez v3, :cond_8

    goto :goto_1

    :cond_8
    return-object v3

    :cond_9
    move v9, v3

    :goto_3
    if-gez v9, :cond_a

    .line 2756
    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_4

    :cond_a
    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :goto_4
    if-nez v3, :cond_e

    .line 2757
    iget-object v10, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->first:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2758
    new-instance v11, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-object v2, v11

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, v10

    move-object v7, v0

    invoke-direct/range {v2 .. v7}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;-><init>(ILjava/lang/Object;Ljava/lang/Object;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)V

    iput-object v11, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->first:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v10, :cond_b

    .line 2760
    iput-object v11, v10, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->prev:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :cond_b
    if-gez v9, :cond_c

    .line 2762
    iput-object v11, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_5

    .line 2764
    :cond_c
    iput-object v11, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2765
    :goto_5
    iget-boolean p1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-nez p1, :cond_d

    .line 2766
    iput-boolean v8, v11, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    goto :goto_6

    .line 2768
    :cond_d
    invoke-direct {p0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->lockRoot()V

    .line 2770
    :try_start_0
    iget-object p1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    invoke-static {p1, v11}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->balanceInsertion(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object p1

    iput-object p1, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2772
    invoke-direct {p0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->unlockRoot()V

    :goto_6
    return-object v1

    :catchall_0
    move-exception p1

    invoke-direct {p0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->unlockRoot()V

    throw p1

    :cond_e
    move-object v0, v3

    goto/16 :goto_0

    :cond_f
    :goto_7
    return-object v0
.end method

.method final removeTreeNode(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode<",
            "TK;TV;>;)Z"
        }
    .end annotation

    .line 2793
    iget-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->next:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;

    check-cast v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2794
    iget-object v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->prev:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v1, :cond_0

    .line 2797
    iput-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->first:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_0

    .line 2799
    :cond_0
    iput-object v0, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->next:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$Node;

    :goto_0
    if-eqz v0, :cond_1

    .line 2801
    iput-object v1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->prev:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2802
    :cond_1
    iget-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->first:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 2803
    iput-object v2, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    return v1

    .line 2806
    :cond_2
    iget-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v0, :cond_16

    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v3, :cond_16

    iget-object v3, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v3, :cond_16

    iget-object v3, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v3, :cond_3

    goto/16 :goto_a

    .line 2809
    :cond_3
    invoke-direct {p0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->lockRoot()V

    .line 2812
    :try_start_0
    iget-object v1, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2813
    iget-object v3, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v1, :cond_c

    if-eqz v3, :cond_c

    move-object v4, v3

    .line 2816
    :goto_1
    iget-object v5, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v5, :cond_4

    move-object v4, v5

    goto :goto_1

    .line 2818
    :cond_4
    iget-boolean v5, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    iget-boolean v6, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    iput-boolean v6, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    iput-boolean v5, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    .line 2819
    iget-object v5, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2820
    iget-object v6, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne v4, v3, :cond_5

    .line 2822
    iput-object v4, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2823
    iput-object p1, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_3

    .line 2826
    :cond_5
    iget-object v7, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2827
    iput-object v7, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v7, :cond_7

    .line 2828
    iget-object v8, v7, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne v4, v8, :cond_6

    .line 2829
    iput-object p1, v7, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_2

    .line 2831
    :cond_6
    iput-object p1, v7, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2833
    :cond_7
    :goto_2
    iput-object v3, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2834
    iput-object v4, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2836
    :goto_3
    iput-object v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2837
    iput-object v1, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2838
    iput-object v4, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2839
    iput-object v5, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v5, :cond_8

    .line 2840
    iput-object p1, v5, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2841
    :cond_8
    iput-object v6, v4, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v6, :cond_9

    move-object v0, v4

    goto :goto_4

    .line 2843
    :cond_9
    iget-object v1, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne p1, v1, :cond_a

    .line 2844
    iput-object v4, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_4

    .line 2846
    :cond_a
    iput-object v4, v6, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    :goto_4
    if-eqz v5, :cond_b

    goto :goto_5

    :cond_b
    move-object v5, p1

    :goto_5
    move-object v1, v5

    goto :goto_6

    :cond_c
    if-eqz v1, :cond_d

    goto :goto_6

    :cond_d
    if-eqz v3, :cond_e

    move-object v1, v3

    goto :goto_6

    :cond_e
    move-object v1, p1

    :goto_6
    if-eq v1, p1, :cond_11

    .line 2859
    iget-object v3, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iput-object v3, v1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-nez v3, :cond_f

    move-object v0, v1

    goto :goto_7

    .line 2862
    :cond_f
    iget-object v4, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne p1, v4, :cond_10

    .line 2863
    iput-object v1, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_7

    .line 2865
    :cond_10
    iput-object v1, v3, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2866
    :goto_7
    iput-object v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iput-object v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    iput-object v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2869
    :cond_11
    iget-boolean v3, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->red:Z

    if-eqz v3, :cond_12

    goto :goto_8

    :cond_12
    invoke-static {v0, v1}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->balanceDeletion(Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;)Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    move-result-object v0

    :goto_8
    iput-object v0, p0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->root:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne p1, v1, :cond_15

    .line 2873
    iget-object v0, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-eqz v0, :cond_15

    .line 2874
    iget-object v1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne p1, v1, :cond_13

    .line 2875
    iput-object v2, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->left:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    goto :goto_9

    .line 2876
    :cond_13
    iget-object v1, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    if-ne p1, v1, :cond_14

    .line 2877
    iput-object v2, v0, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->right:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;

    .line 2878
    :cond_14
    :goto_9
    iput-object v2, p1, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;->parent:Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeNode;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2882
    :cond_15
    invoke-direct {p0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->unlockRoot()V

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    invoke-direct {p0}, Lio/netty/util/internal/chmv8/ConcurrentHashMapV8$TreeBin;->unlockRoot()V

    throw p1

    :cond_16
    :goto_a
    return v1
.end method
